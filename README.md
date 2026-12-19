# Lab 5 – Interrupt Generator

## Overview

In this lab, I designed a custom AXI4-Lite interrupt generator for the Zybo Z7. The goal was to send an interrupt from the programmable logic to the Zynq Processing System and use a C program in Vitis to handle it.

## Design Summary

I wrote the interrupt generator in Verilog and packaged it as an AXI4-Lite IP in Vivado. I connected the IP to the Zynq Processing System through the AXI Interconnect and wired int_out to IRQ_F2P[0].

### Vivado Block Diagram

<img width="1043" height="427" alt="image" src="https://github.com/user-attachments/assets/ca0bea1a-15ed-4ccf-a7c5-c5da80fd84d0" />

## Verification and Results

I wrote a testbench that held sig_in high for five clock cycles. With interrupts enabled, int_out went high on the first cycle and stayed high until I cleared it on the fourth. It stayed low on the fifth cycle, showing that one rising edge generated only one interrupt. With interrupts disabled, the same input produced no interrupt.

I also added an AXI4-Lite testbench to generate an interrupt, read its status, and clear it. In Vitis, I added a serial menu to enable, disable, generate, and clear interrupts. The interrupt service routine increments the count, prints it to the terminal, and clears the interrupt. The menu also lets me check the register values and reset the count between tests.

### PuTTY Terminal Output


## References

- ECE 520/L Lab 5 – Interrupt Generator Lab Manual
- ChatGPT
