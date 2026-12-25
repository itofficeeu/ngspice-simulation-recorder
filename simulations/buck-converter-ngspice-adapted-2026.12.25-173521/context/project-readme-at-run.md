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

## Design Objectives

| Parameter | Target |
|---|---:|
| Input voltage | 12 V DC |
| Output voltage | Adjustable, 4–9 V DC |
| Nominal output voltage | 6 V DC |
| Maximum output current | 200 mA |
| Switching frequency | Approximately 21.5 kHz |
| Topology | Non-synchronous buck converter |
| Control | Discrete BJT comparator |
| Power MOSFET | IRF9540N |

These are design objectives, not verified performance specifications.

## Circuit Files

* `buck-converter.cir` — Main ngspice circuit file.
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

From this directory, run:

```bash
ngspice buck-converter.cir
```

For batch simulation, use the parameter -b:

```bash
ngspice -b buck-converter.cir
```

## Status

The circuit is under development.

The project is used to investigate the behaviour of the discrete control circuit, switching stage, feedback loop and overall converter performance.

Simulation results and individual experiments are recorded separately.

## Notes

This is an experimental electronics project. Simulation results do not necessarily represent the performance of a physical implementation.
