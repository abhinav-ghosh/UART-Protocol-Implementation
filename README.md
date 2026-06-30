# UART Protocol Implementation in Verilog

A complete **Universal Asynchronous Receiver/Transmitter (UART)** protocol implementation written from scratch in **Verilog HDL**. This project implements both the **UART Transmitter (TX)** and **Receiver (RX)** using modular RTL design, finite state machines (FSMs), shift registers, and parity generation/checking. The design has been functionally verified through simulation using **Icarus Verilog** and **GTKWave**.

> **Objective:** Gain hands-on experience in RTL design, FSM implementation, digital communication protocols, simulation, and debugging using industry-standard Verilog design practices.

---

## Features

- Full UART Transmitter and Receiver implementation
- 8-bit data transmission
- Odd parity generation and checking
- 1 Start bit
- 1 Stop bit
- Modular RTL architecture
- Independent TX and RX finite state machines
- Parallel-to-Serial (PISO) transmitter
- Serial-to-Parallel (SIPO) receiver
- Negative edge detection for start-bit synchronization
- Half-bit validation before reception
- Baud rate generator
- Loopback verification
- Fully simulated using Icarus Verilog
- Waveform analysis using GTKWave

---

# UART Frame Format

```
| Start | D0 | D1 | D2 | D3 | D4 | D5 | D6 | D7 | Odd Parity | Stop |
```

Frame Size:

- 1 Start Bit
- 8 Data Bits
- 1 Odd Parity Bit
- 1 Stop Bit

**Total = 11 Bits**

---

# Project Architecture

```
                 +-------------------+
                 |    UART TX        |
                 |-------------------|
                 | Baud Generator    |
                 | Parity Generator  |
                 | TX FSM            |
                 | PISO              |
                 +---------+---------+
                           |
                           |
                        TX Line
                           |
                           |
                 +---------v---------+
                 |    UART RX        |
                 |-------------------|
                 | Edge Detector     |
                 | RX FSM            |
                 | SIPO              |
                 | Parity Checker    |
                 +-------------------+
```

---

# Folder Structure

```
UART-Protocol-Implementation
│
├── rtl
│   ├── baud_generator.v
│   ├── parity_generator.v
│   ├── piso.v
│   ├── tx_fsm.v
│   ├── uart_tx.v
│   ├── neg_edge_detector.v
│   ├── rx_fsm.v
│   ├── sipo.v
│   ├── parity_checker.v
│   ├── uart_rx.v
│   └── uart_top.v
│
├── tb
│   └── tb_uart_top.v
│
├── images
│   └── (Waveforms & architecture diagrams)
│
├── README.md
├── LICENSE
└── .gitignore
```

---

# RTL Modules

| Module | Description |
|---------|-------------|
| **baud_generator.v** | Generates baud tick from the system clock. |
| **parity_generator.v** | Generates odd parity for transmitted data. |
| **piso.v** | Converts parallel data into serial UART frame. |
| **tx_fsm.v** | Controls UART transmission sequence. |
| **uart_tx.v** | Top-level UART transmitter module. |
| **neg_edge_detector.v** | Detects falling edge of the start bit. |
| **rx_fsm.v** | Controls UART reception and sampling. |
| **sipo.v** | Converts received serial data into parallel form. |
| **parity_checker.v** | Verifies received parity bit. |
| **uart_rx.v** | Top-level UART receiver module. |
| **uart_top.v** | Integrates TX and RX for loopback testing. |

---

# FSM Overview

## Transmitter FSM

```
IDLE
  │
  ▼
LOAD
  │
  ▼
SHIFT
  │
  ▼
WAIT
  │
  └────────────► IDLE
```

---

## Receiver FSM

```
IDLE
  │
  ▼
HALF_WAIT
  │
  ▼
SHIFT
  │
  ▼
LOAD
  │
  ▼
WAIT
  │
  └────────────► IDLE
```

The receiver validates the detected falling edge by waiting **half a bit period** before beginning data sampling, ensuring reliable start-bit detection.

---

# Simulation

Compile:

```bash
iverilog -o uart_tb rtl/*.v tb/tb_uart_top.v
```

Run:

```bash
vvp uart_tb
```

Open waveform:

```bash
gtkwave uart_top.vcd
```

---

# Sample Output

```
--------------------------------
TX DATA : 10101010
RX DATA : 10101010
PARITY ERROR : 0
--------------------------------
```

The received data matches the transmitted data, confirming successful UART communication.

---

# Verification

The implementation has been verified for:

- Correct UART frame generation
- Correct serial transmission
- Correct receiver synchronization
- Proper half-bit validation
- Accurate data reconstruction
- Odd parity verification
- Successful TX-RX loopback communication

---

# Design Concepts Demonstrated

- Register Transfer Level (RTL) Design
- Finite State Machines (FSM)
- Shift Registers (PISO & SIPO)
- Sequential Logic
- Combinational Logic
- Digital Communication Protocols
- UART Timing
- Parity Generation & Checking
- Modular Hardware Design
- Functional Verification
- Simulation-based Debugging

---

# Tools Used

- Verilog HDL
- Visual Studio Code
- Icarus Verilog
- GTKWave
- Git
- GitHub

---

# Future Improvements

- Configurable baud rate
- Configurable parity modes (Odd/Even/None)
- Configurable stop bits
- Framing error detection
- Receiver timeout detection
- Overrun detection
- FIFO buffers
- Parameterized UART IP
- SystemVerilog testbench
- Randomized verification

---

# Learning Outcomes

This project strengthened my understanding of:

- UART communication protocol
- RTL design methodology
- FSM implementation
- Shift register design
- Timing and synchronization
- Simulation and waveform analysis
- Modular hardware architecture
- Verilog debugging and verification

---

## Author

**Abhinav Ghosh**

B.Tech Electrical Engineering  
Indian Institute of Technology Kanpur

---

## License

This project is released under the MIT License.