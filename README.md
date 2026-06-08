# UART Transmitter in Verilog

## Overview

This project implements a UART (Universal Asynchronous Receiver/Transmitter) Transmitter using Verilog HDL.

The design uses a finite state machine (FSM), baud-rate generator, and shift register to serialize 8-bit parallel data into a UART-compatible serial stream.

## Features

* Configurable baud rate
* Configurable clock frequency
* FSM-based control logic
* Start bit generation
* 8-bit data transmission
* Stop bit generation
* Simulation-ready testbench
* Synthesizable RTL

## Architecture

The transmitter operates through four states:

1. **IDLE**

   * Waits for transmission request (`load` signal)

2. **LOAD**

   * Loads start bit, data bits, and stop bit into a shift register

3. **TRANSMIT**

   * Shifts data out serially at the configured baud rate

4. **STOP**

   * Sends stop bit and returns to IDLE

## UART Frame Format

```text
| Start | D0 | D1 | D2 | D3 | D4 | D5 | D6 | D7 | Stop |
|   0   |            8-bit Data            |  1   |
```

## Simulation

Compile:

```bash
iverilog uart_tx.v uart_tx_tb.v -o uart_sim
```

Run:

```bash
vvp uart_sim
```

Generated waveform:

```text
uart_tx.vcd
```

## Example Waveform

See:

```text
images/waveform.png
```

## Skills Demonstrated

* Verilog HDL
* RTL Design
* Finite State Machines (FSM)
* Shift Registers
* Baud Rate Generation
* Digital Design Verification
* Hardware Simulation

## Simulation verified:
* FSM transitions from IDLE → LOAD → TRANSMIT → STOP
* UART frame loaded into shift register
* Start bit generation verified
* Serial transmission verified through waveform analysis

## Future Improvements

* UART Receiver
* Parity Bit Support
* Configurable Data Width
* FIFO Integration
* Full Duplex UART System
