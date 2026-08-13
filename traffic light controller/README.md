# Traffic Light Controller Using Verilog HDL

## 1. Project Title

Traffic Light Controller Design and Simulation Using Verilog HDL

## 2. Introduction

A traffic light controller is a digital control system used to manage
traffic at road intersections.

This project implements a simple traffic light controller using Verilog HDL.
The controller operates using a Finite State Machine (FSM).

The traffic lights have three states:

- RED
- GREEN
- YELLOW

The controller continuously changes the traffic signal according to the
defined timing sequence.

## 3. Objective

The objectives of this project are:

- To design a traffic light controller using Verilog HDL.
- To understand Finite State Machines.
- To control RED, YELLOW, and GREEN signals.
- To create a Verilog testbench.
- To simulate the design.
- To verify the correct sequence of traffic lights.

## 4. Traffic Light Sequence

The controller follows this sequence:

RED → GREEN → YELLOW → RED

The timing used in this project is:

| State | Duration |
|-------|----------|
| RED | 5 clock cycles |
| GREEN | 5 clock cycles |
| YELLOW | 2 clock cycles |

## 5. Inputs

| Input | Description |
|-------|-------------|
| clk | System clock |
| reset | Resets the controller |

## 6. Outputs

| Output | Description |
|--------|-------------|
| red | RED traffic light |
| yellow | YELLOW traffic light |
| green | GREEN traffic light |

Only one traffic light is HIGH at a time.

## 7. Block Diagram

                 +----------------------+
                 |                      |
        clk ---->|                      |
                 | Traffic Light        |----> RED
      reset ---->| Controller           |----> YELLOW
                 |                      |----> GREEN
                 +----------------------+

## 8. Finite State Machine

The controller consists of three states:

```text
        +------+
        | RED  |
        +------+
           |
           | 5 cycles
           v
        +-------+
        | GREEN |
        +-------+
           |
           | 5 cycles
           v
        +--------+
        | YELLOW |
        +--------+
           |
           | 2 cycles
           v
          RED