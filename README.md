# Traffic Light Controller using Verilog

## Overview
This project implements a Traffic Light Controller using Verilog HDL. The controller simulates the operation of a three-light traffic signal with Red, Yellow, and Green states using a finite state machine (FSM).

## Features
- Finite State Machine (FSM) based design
- Red, Yellow, and Green light control
- Configurable timing for each light
- Synchronous reset
- Easy to simulate using ModelSim or Quartus Prime

## State Sequence
RED → GREEN → YELLOW → ALL RED → RED

## Files
- traffic_light.v : Verilog source code
- traffic_light_tb.v : Testbench for simulation
- README.md : Project documentation

## Software Used
- Intel Quartus Prime 20.1
- ModelSim Intel FPGA Edition

## Inputs
 clk - System Clock 
 rst - Active High Reset 

## Outputs
 red - Red Light 
 yellow - Yellow Light 
 green - Green Light 

## Simulation
Compile the design and testbench in ModelSim and run the simulation to observe the traffic light sequence.

## Applications
- FPGA Learning
- Traffic Signal Automation
- FSM Design Practice
