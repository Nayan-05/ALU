# 3-Stage Pipelined ALU

This project implements a 3-stage pipelined Arithmetic Logic Unit (ALU) designed for high throughput and verified using a comprehensive SystemVerilog testbench.

## Features
- **Pipelined Architecture:** 3-stage design to maximize clock frequency.
- **Verification Environment:** Class-based OOP testbench (Generator, Driver, Monitor, Scoreboard).
- **Static Timing Analysis:** Verified in Vivado to meet 100MHz timing constraints.

## RTL Modules:
- **ALU.v:** The top-level module that integrates the arithmetic, logical, and shifter units.
- **arithmetic_op.v:** Handles core arithmetic operations like addition and subtraction.
- **barrel_shifter_op.v:** Performs high-speed bitwise shifting operations.
- **flag_update.v:** Manages status flags (Zero, Carry, Overflow) based on operation results.
- **logical_op.v:** Executes bitwise logical operations (AND, OR, XOR).
- **mux_sel.v:** Implements the selection logic for output routing.
- **register.v:** Stores data for the 3-stage pipelining process.

## Verification Components:
- **environment.sv:** The heart of the testbench that coordinates the generator, driver, and scoreboard.
- **agent.sv:** Houses the driver, monitor, and generator to create a modular verification environment.
- **scoreboard.sv:** Compares the actual output from the RTL against expected values to ensure functional correctness.

## Project Metrics
- **Timing:** 7.92ns WNS (100MHz target).
- **Power:** 10mW dynamic power footprint.

## Directory Structure
- `/rtl`: Verilog design sources.
- `/sim`: SystemVerilog verification environment files.
- `/docs`: Performance reports and timing/power analysis screenshots.
