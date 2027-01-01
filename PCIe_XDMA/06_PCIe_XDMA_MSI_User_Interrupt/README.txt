## 06 - PCIe XDMA MSI User Interrupt

This project implements and verifies FPGA-to-host interrupt communication using the Xilinx XDMA IP, AXI GPIO, and a custom RTL interrupt timer.

### System Configuration

| Parameter | Value |
|---|---|
| Host | HP EliteDesk 800 G4 |
| FPGA | XCKU5P-2FFVB676I |
| PCIe Link | Gen3 x4 |
| AXI Clock Frequency | 250 MHz |
| Interrupt Configuration | MSI, 1 vector |
| User Interrupts | 1 |
| Timer Cycles | 1,000,000 |
| Timer Duration | 4 ms |
| Operating System | Ubuntu 24.04.5 LTS |
| Linux Kernel | 7.0.0-56-generic |
| XDMA Driver | v2025.2.0 |

### Hardware Architecture

C Application
    ↓
XDMA AXI4-Lite Master
    ↓
AXI GPIO Control Register
    ↓
Custom RTL Interrupt Timer
    ↓
XDMA User Interrupt Interface
    ↓
Linux XDMA Driver
    ↓
C Application

The host application configures the timer through `/dev/xdma0_user` and waits for interrupt notification using a blocking read on `/dev/xdma0_events_0`.

The RTL asserts `usr_irq_req` upon timer completion and maintains the interrupt request until XDMA acknowledgment and host clearance.

### Register Map

| Offset | Register | Bit | Description |
|---|---|---|---|
| 0x00 | CONTROL | [0] | START |
| 0x00 | CONTROL | [1] | CLEAR |
| 0x08 | STATUS | [0] | BUSY |
| 0x08 | STATUS | [1] | IRQ_PENDING |
| 0x08 | STATUS | [2] | ACK_SEEN |

### Hardware Verification

Hardware verification was performed using Vivado 2022.2 ILA and a Linux C application.

- Successful timer configuration through AXI4-Lite.
- Correct interrupt request and acknowledgment handshake.
- Successful interrupt notification to the Linux application.
- Correct interrupt clearance and return to IDLE.

```text
Timer Cycles   = 1,000,000
Timer Duration = 4 ms

START: waiting for XDMA user interrupt 0...
event=1 status=0x00000006
after CLEAR=0x00000000

USER IRQ PASS
```

The successful hardware verification establishes the foundation for interrupt-driven FPGA processing and integration of AXI4-Lite control, AXI4-Stream DMA, and custom RTL accelerators.