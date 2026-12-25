# ngspice Simulation Recorder

A Bash-based tool for recording, archiving and documenting ngspice simulation experiments.

The purpose is simple: preserve the technical information needed to understand and reproduce a simulation run.

Instead of manually collecting circuit files, models, plots and terminal output, the recorder does this automatically.

## 1. Features

The recorder currently provides the following functionality:

- Launches ngspice in interactive or batch mode.
- Records the ngspice terminal session, including warnings and errors.
- Archives an exact copy of the circuit file used.
- Copies external SPICE model files from the circuit's `models/` directory.
- Archives the ngspice configuration (`.spiceinit`).
- Collects files generated or modified during the simulation.
- Extracts selected measurements from the ngspice terminal output.
- Creates a Markdown experiment record for each simulation.
- Records simulation timestamps and ngspice version.
- Records relevant operating system and Git information, when available.
- Generates SHA-256 checksums for archived files.

Git integration is optional. The recorder also works in projects that are not Git repositories.

The recorder runs locally on Linux. No cloud service or external account is required.

## 2. Requirements

The recorder is developed for Linux and requires:

- Bash
- ngspice
- `script` (util-linux)
- `realpath`
- `sha256sum`
- `find`
- `sort`
- `xargs`
- Standard Linux command-line utilities

Git is optional. When available, the recorder captures relevant repository information.

The recorder checks for its required commands before starting.

### Companion tools

The `tools/` directory also contains helper scripts:

- `_a-tool-svg-to-png.sh`
- `_a-tool-pdf-to-png.sh`

Keep these scripts alongside `ngspice-record.sh`.

## 3. Installation

Clone or download the repository.

Make the recorder executable:

```bash
chmod +x tools/ngspice-record.sh
```

The recorder can then be launched from the project root.

## 4. Usage

### Interactive mode

Basic invocation:

```bash
./tools/ngspice-record.sh circuits/buck-converter/ngspice-adapted.cir
```

The circuit file can be supplied using either a relative or absolute path.

The recorder launches ngspice in interactive mode by default.

When you have finished working with ngspice, enter:

```text
quit
```

The recorder then completes the experiment archive.

### Batch mode

Additional ngspice arguments can be supplied after the circuit filename.

For example:

```bash
./tools/ngspice-record.sh circuits/buck-converter/ngspice-adapted.cir -b
```

This launches ngspice in batch mode.

Note that batch mode does not support interactive plot commands.

### Working directory

The recorder launches ngspice from the directory containing the original circuit file.

This preserves the normal behaviour of relative model includes and other file references.

The recorder itself can be launched from the project root.

## 5. Simulation archive

Each simulation receives its own timestamped directory under `simulations/`.

The archive location depends on the project:

- When the circuit file belongs to a Git repository, archives are stored relative to the Git repository root.
- When no Git repository is found, the recorder uses its own project root as the archive root.

This allows the recorder to work independently of Git.

Directory names include the project directory, circuit filename and simulation timestamp.

Example:

```text
simulations/
└── buck-converter-ngspice-adapted-2026.12.25-160724/
    ├── circuit.cir
    ├── models/
    ├── .spiceinit
    ├── context/
    │   └── project-readme-at-run.md
    ├── generated/
    ├── README.md
    ├── metadata.txt
    ├── terminal.log
    └── SHA256SUMS
```

The actual contents depend on the files available and generated during the simulation.

### Archived files

| File or directory | Description |
|---|---|
| `circuit.cir` | Exact copy of the circuit file used |
| `models/` | Archived SPICE model dependencies |
| `.spiceinit` | Archived ngspice configuration |
| `context/` | Project documentation snapshot |
| `generated/` | Files created or modified during the simulation |
| `README.md` | Generated experiment record |
| `metadata.txt` | Simulation and environment metadata |
| `terminal.log` | Recorded ngspice terminal session |
| `SHA256SUMS` | SHA-256 checksums of archived files |

Not every archive necessarily contains every file or directory listed above.

## 6. Generated files and plots

The recorder collects files created or modified in the circuit directory during an ngspice session.

These are placed in the archive's `generated/` directory.

This includes plots exported using ngspice's `hardcopy` command.

For example, PostScript export:

```spice
set hcopydevtype = ps
hardcopy plot.ps v(Buck_Out)
```

SVG export:

```spice
set hcopydevtype = svg
hardcopy Buck_Out.svg v(Buck_Out)
```

The recorder copies the generated files into the simulation archive. The original files remain in the circuit directory.

Files saved elsewhere, such as in `/tmp`, are not automatically collected.

## 7. Simulation record

Each simulation archive contains a generated `README.md`.

This is the experiment record.

It includes:

- Simulation ID and timestamps.
- Run details and ngspice exit status.
- References to archived files.
- Selected measurements extracted from the terminal log.
- Sections for documenting changes, purpose, results, observations and conclusions.

The sections for changes and observations are intended for manual editing after the simulation.

The recorder collects technical information and numerical results. Interpretation and conclusions remain the responsibility of the experimenter.

The generated README is an ordinary Markdown document and can be edited in a text editor or Obsidian.

## 8. Customising measurement extraction

The recorder includes an example configuration for extracting selected measurements from the ngspice terminal log.

The configuration is defined near the beginning of `tools/ngspice-record.sh`:

```bash
MEASUREMENTS_TO_EXTRACT=(
    "ir1_avg|Sawtooth charging current — average (A)"
    "f_saw|Sawtooth frequency (Hz)"
    "buck_out_avg|Buck output voltage — average (V)"
)
```

Each entry consists of:

1. The measurement name used in the ngspice output.
2. A human-readable description.

The two fields are separated by a vertical bar (`|`).

The extracted values are added to the `Selected measurements` section of the generated simulation README.

The recorder distinguishes between:

- Measurements found in the log.
- Explicitly failed measurements.
- Measurements not found in the log.
- Invalid measurement intervals.

Only the numerical result is extracted. The complete ngspice output remains available in `terminal.log`.

The supplied configuration is an example. Modify the list to match the measurements used in your own circuits.

## 9. Git integration

Git is optional.

When the circuit file belongs to a Git repository, the recorder captures relevant repository information, including the current commit reference and working tree changes.

This provides additional context about the project state when the simulation was performed.

The recorder does not require the project to be under version control.

When no Git repository is found, the recorder continues normally and stores the simulation archive relative to its own project root.

## 10. Reproducibility and checksums

A simulation archive preserves important technical inputs and outputs from the original run.

These include:

- The circuit file.
- Local SPICE models.
- ngspice configuration.
- Terminal output.
- Generated plots and data files.
- Simulation metadata.
- Selected numerical measurements.

The `SHA256SUMS` file contains checksums that can be used to verify the integrity of the archived files.

The archived circuit, models and configuration are kept together so that later modifications to the original project do not alter the archived inputs.

The archive is intended to support reproducibility. However, external dependencies, missing model files, different ngspice versions and differences between simulation environments may still affect results.

## 11. Obsidian compatibility

The generated experiment records are ordinary Markdown documents.

The `simulations/` directory can be included in an Obsidian vault to maintain a searchable history of simulation experiments.

### Showing all archived files

The simulation archives contain file extensions such as `.cir` and `.lib`, which Obsidian may hide by default.

To make all archived files visible:

1. Open Settings.
2. Select Files and links.
3. Enable Show all file types.

This makes circuit files and SPICE model files visible in the File Explorer.

Obsidian may still use an external application to open file types it cannot handle natively.

## 12. Design principles

The recorder is intended to preserve technical information needed to understand and reproduce a simulation.

The emphasis is on:

- The circuit and its dependencies.
- The simulation configuration.
- The actual ngspice output.
- Generated plots and data.
- Relevant measurements.
- The project state at the time of the run.

It aims to avoid recording personal, machine-specific or company-specific information unless it serves a clear technical purpose.

## 13. Project status

Experimental.

The recorder is being developed and tested using a discrete non-synchronous buck converter as its example project.

The script and its measurement extraction configuration are intended to be adapted for other ngspice projects.