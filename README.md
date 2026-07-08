# 3-Stage Pipelined ALU

This project implements a 3-stage pipelined Arithmetic Logic Unit (ALU) designed for high throughput and verified using a comprehensive SystemVerilog testbench.

## Features
- **Pipelined Architecture:** 3-stage design to maximize clock frequency.
- **Verification Environment:** Class-based OOP testbench (Generator, Driver, Monitor, Scoreboard).
- **Static Timing Analysis:** Verified in Vivado to meet 100MHz timing constraints.

## Project Metrics
- **Timing:** 7.92ns WNS (100MHz target).
- **Power:** 10mW dynamic power footprint.

## Directory Structure
- `/rtl`: Verilog design sources.
- `/sim`: SystemVerilog verification environment files.
- `/docs`: Performance reports and timing/power analysis screenshots.
