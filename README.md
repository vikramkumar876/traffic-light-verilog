# FPGA-Based Traffic Light Controller

## Project Overview
A Verilog HDL-based traffic light controller designed for FPGA implementation using the Digilent Arty S7-50 (Xilinx Spartan-7).

## Features
- FSM-based traffic light controller.
- Red, Green and Yellow light sequencing.
- Configurable timing using clock counters.
- Four-digit seven-segment display interface.
- Flashing display during the Yellow state.
- Asynchronous reset.

## Hardware Platform
- FPGA Board: Digilent Arty S7-50
- FPGA Family: Xilinx Spartan-7
- Clock: 12 MHz

## Tools Used
- Xilinx Vivado 2022.2
- Verilog HDL
- Behavioral Simulation

## Repository Structure
| File | Description |
|---|---|
| traffic_light_project.v | Main RTL design |
| traffic_light_project_tb.v | Testbench |
| traffic.xdc | FPGA pin constraints |
| simulation-waveform.png | Simulation screenshot |
| elaborated_design.png | Vivado elaborated RTL design |

## Elaborated Design
The Vivado elaborated view shows the RTL structure of the traffic light controller.

![Traffic light controller elaborated design in Vivado](elaborated_design.png)

## Simulation
Behavioral simulation performed using Vivado Simulator.

![Traffic light controller simulation waveform](simulation-waveform.png)

## Future Improvements
- Pedestrian crossing support.
- Configurable timing.
- Enhanced display functionality.

## Author
Vikram Katoch
