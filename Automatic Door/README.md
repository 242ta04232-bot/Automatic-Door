# Automatic Door System using Verilog

## Overview

This project implements an Automatic Door System using Verilog HDL.

The system uses a sensor to detect a person approaching the door.
When the sensor is activated, the door opens automatically.
When the person leaves and the sensor becomes inactive, the door closes.

The design is implemented using a Finite State Machine (FSM).

## Project Structure

```text
Automatic-Door-Verilog/
│
├── README.md
├── automatic_door.v
├── tb_automatic_door.v
└── simulation/
    └── waveform.vcd