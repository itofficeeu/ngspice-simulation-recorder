# Discrete Non-Synchronous Buck Converter

NOTE: Terminal commands in this file might need change, as this is a first test of the bash script processing simulations.

Example that works:
/Desktop/ngspice-recorder-test-1$ ./tools/ngspice-record.sh circuits/buck-converter/buck_converter_complete-1.cir


## Overview

This project contains the ngspice circuit files for a non-synchronous buck converter using a discrete transistor-based control circuit.

The project explores the design and simulation of a DC-DC converter using discrete analog electronics rather than a dedicated switching regulator controller.

The control circuit consists of:

* A sawtooth waveform generator based on a TLC555 timer.
* A discrete BJT comparator.
* A discrete transistor-based MOSFET gate driver.
* A high-side P-channel MOSFET power stage.


## Using ngspice Simulation Recorder

This circuit is used as an example project for ngspice Simulation Recorder.

The simulation includes several external SPICE models, interactive measurements and automatically generated SVG plots.

Running the circuit through the recorder creates a timestamped simulation archive containing:

* The exact circuit file and its external models.
* The ngspice terminal session, including commands entered interactively.
* Generated plots and data files.
* Simulation measurements and metadata.

Each simulation run is preserved separately, making it easier to revisit, compare, reproduce and share experiments.


## Design Targets

| Parameter | Target |
|---|---:|
| Input voltage | 12 V DC |
| Switching frequency | Approximately 21.5 kHz |
| Topology | Non-synchronous buck converter |
| Control | Discrete BJT comparator |
| Power MOSFET | IRF9540N |

These are design objectives, not verified performance specifications.

## Circuit Files

* `complete-1.cir` — Main ngspice circuit file.
* `models/` — External SPICE models required by the simulation.

### External Models

The circuit currently includes the following model files:

* 1N5817.lib
* 1N5822RL.lib
* TLC555_6.LIB
* irf9540npbf.lib
* standard.lib
* zener.lib

The model files are referenced using relative paths.

## Requirements

* ngspice

The circuit has been developed and tested using ngspice on Linux.

## Running the Simulation

From the root directory, run:

```bash
./tools/ngspice-record.sh circuits/buck-converter/complete-1.cir 
```

For batch simulation, use the parameter -b:

```bash
./tools/ngspice-record.sh circuits/buck-converter/complete-1.cir -b
```

## Generated Simulation Outputs

The circuit includes several ngspice plot exports in SVG format. These are generated during the simulation and collected automatically by ngspice Simulation Recorder.

The exported plots cover different parts of the circuit:

* `IR1.svg` — Sawtooth generator charging current.
* `IQ101_IN.svg` — Comparator input transistor current.
* `Sawtooth_Netq101b.svg` — Sawtooth waveform.
* `vout+_gate.svg` — Output voltage and gate signal.
* `gate_net_d2-a.svg` — Gate and switching node signals.
* `Buck_Out.svg` — Buck converter output voltage.

The recorder copies generated files into the `generated/` directory of the simulation archive.

This provides a convenient way to preserve and share the plots alongside the exact circuit file, SPICE models and recorded terminal session.

## Status

The circuit is under development.

The project is used to investigate the behaviour of the discrete control circuit, switching stage, feedback loop and overall converter performance.

Simulation results and individual experiments are recorded separately.

## Notes

This is an experimental electronics project. Simulation results do not necessarily represent the performance of a physical implementation.
