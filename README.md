# Traffic Light Controller using Verilog FSM

## Overview

This project implements a **Traffic Light Controller using a Finite State Machine (FSM)** in Verilog.
The controller cycles through the standard traffic light sequence:

**RED → GREEN → YELLOW → RED**

The design is implemented using a **Moore FSM architecture**, where the outputs depend only on the current state.
Simulation is performed using **Icarus Verilog**, and the waveform output is visualized using **GTKWave**.

---

## FSM Design

The controller has **three states**:

| State | Output (RGY) | Description     |
| ----- | ------------ | --------------- |
| S0    | 100          | RED light ON    |
| S1    | 010          | GREEN light ON  |
| S2    | 001          | YELLOW light ON |

### State Transition

RED → GREEN → YELLOW → RED

State diagram:

```
      +-------+
      |  RED  |
      +-------+
          |
          v
      +-------+
      | GREEN |
      +-------+
          |
          v
      +--------+
      | YELLOW |
      +--------+
          |
          v
         RED
```

---

## Project Structure

```
Traffic-Light-FSM/

├── src
│   └── traffic_light.v
│        # Verilog implementation of the FSM

├── test
│   └── traffic_light_tb.v
│        # Testbench for simulation

├── waves
│   └── waveform.vcd
│        # Generated simulation waveform

├── docs
│   └── stateDiagram.txt
│        # FSM state transition description

└── README.md
```
