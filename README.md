# ngspice Simulation Recorder


* Where did ngspice save your plots?

* Which circuit version and models produced those results?

* What did you change during the simulation?


**Record it all automatically.**

ngspice Simulation Recorder is a Bash-based tool for archiving, documenting and preserving ngspice simulation experiments.

It automatically collects generated plots and data files, records the interactive ngspice terminal session, and archives the circuit files, models and simulation environment.

The result is a structured record of each simulation run that you can revisit, share and discuss with others.

Git integration is entirely optional.

The recorder runs locally on your Linux machine. No cloud service or external account required.


## Features

The recorder currently collects:

* Exact copy of the circuit file used.
* External SPICE model files from the circuit's `models/` directory.
* ngspice configuration (`.spiceinit`).
* Project README snapshot.
* Complete ngspice terminal session, including commands entered, output, warnings and errors.
* Simulation start and finish timestamps.
* ngspice version.
* Operating system and kernel information.
* Git repository information, including commit reference and working tree changes.
* SHA-256 checksums of archived files.
* Selected simulation measurements extracted into a Markdown experiment record.
* Files generated or modified during the simulation.

## Requirements

The script is developed for Linux and requires:

* Bash
* ngspice
* `script` (util-linux)
* `realpath`
* `sha256sum`
* `find`
* `sort`
* `xargs`
* Standard Linux command-line utilities

Git is optional. When available, the recorder captures repository information, including the current commit reference and working tree changes.

The recorder checks for its required commands before starting.

## Installation

Clone or download the repository.

Make the recorder executable:

```bash
chmod +x tools/ngspice-record.sh
```

The script can then be run from the repository root.

## Usage

Basic invocation:

```bash
./tools/ngspice-record.sh circuits/buck-converter/complete-1.cir
```

The circuit file can be supplied using either a relative or absolute path.

The recorder launches ngspice in interactive mode by default.

When ngspice finishes its simulation, it normally presents a prompt similar to:

```text
ngspice 474 ->
```

Enter:

```text
quit
```

The recorder then completes the experiment archive and creates the Markdown experiment record.

Additional ngspice arguments can be supplied after the circuit filename. For example:

```bash
./tools/ngspice-record.sh circuits/buck-converter/complete-1.cir -b
```

Note that ngspice batch mode does not support interactive plot commands.

### Working directory

The recorder launches ngspice from the directory containing the original circuit file.

This preserves the normal behaviour of relative model includes and other file references.

The simulation archive is created under the Git repository root. If the circuit file is not inside a Git repository, the circuit directory is used instead.

## Simulation archive

Each simulation receives its own timestamped directory under `simulations/`.

Directory names include the project directory, circuit filename and timestamp.

Example:

```text
simulations/
└── buck-converter-complete-1-2026.12.19-144404/
    ├── circuit.cir
    ├── models/
    ├── .spiceinit
    ├── context/
    │   └── project-readme-at-run.md
    ├── generated/
    ├── README.md
    ├── metadata.txt
    ├── terminal.log
    ├── git-head.txt
    ├── git-status.txt
    └── SHA256SUMS
```

### Archived files

| File or directory | Description |
|---|---|
| `circuit.cir` | Exact circuit file used |
| `models/` | Archived SPICE model dependencies |
| `.spiceinit` | Archived ngspice configuration |
| `context/` | Project documentation snapshot |
| `generated/` | Files created or modified during the simulation |
| `README.md` | Obsidian-compatible simulation record |
| `metadata.txt` | Simulation and system metadata |
| `terminal.log` | Complete recorded ngspice terminal session, including commands entered and simulation output. |
| `git-head.txt` | Git commit reference |
| `git-status.txt` | Git working tree status |
| `SHA256SUMS` | SHA-256 checksums of archived files |

The archived circuit, models and configuration are kept together so that the simulation can be reproduced independently of subsequent changes to the working project.

### Generated files

Files created or modified in the circuit directory during an ngspice session are collected in the `generated/` directory of the simulation archive.

This includes plots exported using ngspice's `hardcopy` command.

PostScript export:

```spice
set hcopydevtype = ps
hardcopy plot.ps v(Buck_Out)
```

SVG export:

```spice
set hcopydevtype = svg
hardcopy Buck_Out.svg v(Buck_Out)
```

The recorder copies these files into the simulation archive. The original files remain in the circuit directory.

Files saved elsewhere, such as in `/tmp`, are not automatically collected.

## Simulation record

Each simulation archive contains a generated `README.md`.

The record includes:

* Simulation ID and timestamps.
* Run details and ngspice exit status.
* Archived file references.
* A section for documenting changes and the purpose of the experiment.
* A section for results, observations and conclusions.
* Selected measurements extracted from the terminal log.

The sections for changes and observations are intended for manual editing after the simulation.

The generated measurements provide numerical results, but interpretation and conclusions remain the responsibility of the experimenter.

## Customising measurement extraction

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

* Measurements found in the log.
* Explicitly failed measurements.
* Measurements not found in the log.
* Invalid measurement intervals.

Only the numerical result is extracted. The complete ngspice output remains available in `terminal.log`.

The supplied configuration is an example. Users are encouraged to modify the list to match the measurements in their own circuits.

## Git integration

The recorder detects the Git repository containing the circuit file.

It records the current commit reference and working tree state.

The `metadata.txt` file also includes staged and unstaged tracked changes.

This helps identify the state of the project when a simulation was performed, including changes that have not yet been committed.

The recorder also creates:

* `git-head.txt` — the current commit reference.
* `git-status.txt` — the working tree status.

If no Git repository is found, the recorder falls back to the circuit directory for storing simulation archives.

## Reproducibility and checksums

Each simulation archive includes copies of the circuit file, local SPICE models and ngspice configuration.

This means later changes to the original project do not alter the archived inputs.

The `SHA256SUMS` file contains checksums for the archived files. These can be used to verify that the archived files have not been modified.

The Git information and metadata provide additional context about the environment and project state at the time of the simulation.

The archive is intended to support reproducibility, although external dependencies and differences between simulation environments may still affect results.

## Obsidian

The generated `README.md` files are ordinary Markdown documents and can be opened directly in Obsidian.

The `simulations/` directory can be included in an Obsidian vault to maintain a searchable history of experiments.

### Obsidian configuration

The simulation archive contains files with extensions such as `.cir` and `.lib`, which Obsidian may hide by default.

To make all archived files visible in Obsidian:

1. Open Settings.
2. Select Files and links.
3. Enable Show all file types.

This makes the circuit files and SPICE model files visible in the File Explorer. Obsidian may still use an external application to open file types it cannot handle natively.

## Project status

Experimental.

The script is being developed and tested using a discrete non-synchronous buck converter as its example circuit.

The structure and measurement extraction configuration are intended to be adapted by future users.# ngspice-simulation-recorder
A Bash-based tool for automatically recording, archiving and documenting ngspice simulation experiments, including plots, circuit versions, models and simulation settings.
