## 04 - PCIe XDMA AXI GPIO Hardware Loopback

This project implements and verifies PCIe memory-mapped I/O (MMIO) between a Linux host and a Kintex UltraScale+ FPGA using the Xilinx XDMA IP and AXI GPIO.

### System Configuration

| Parameter | Value |
|---|---|
| Host | HP EliteDesk 800 G4 |
| FPGA | XCKU5P-2FFVB676I |
| PCIe Link | Gen3 x4 |
| AXI Clock Frequency | 250 MHz |
| AXI GPIO Width | 32 bits |
| BAR0 | AXI4-Lite Master, 64 KB |
| BAR2 | XDMA Registers, 64 KB |
| Operating System | Ubuntu 24.04.5 LTS |
| Linux Kernel | 7.0.0-56-generic |
| XDMA Driver | v2025.2.0 |

### Hardware Architecture

C Application
    ↓
Linux XDMA Driver (mmap)
    ↓
PCIe Root Complex
    ↓
XDMA Endpoint (BAR0)
    ↓
AXI4-Lite Master
    ↓
AXI GPIO CH1 Output
    ↓
AXI GPIO CH2 Input

The host application accesses FPGA registers through `/dev/xdma0_user` using memory-mapped I/O.

### Hardware Verification

Hardware verification was performed using Vivado 2022.2 ILA and a Linux C application.

- Successful PCIe Gen3 x4 link training and enumeration.
- Successful XDMA kernel driver compilation and initialization.
- Correct BAR allocation and memory mapping.
- Successful AXI4-Lite register read and write.
- Matching GPIO loopback data verified through ILA and software.

```text
CH1 Write Offset = 0x00
CH2 Read Offset  = 0x08

CH1 Write Data   = 0x12345678
CH2 Read Data    = 0x12345678

Loopback PASS
```

The successful hardware verification establishes the foundation for PCIe-based register control, custom RTL integration, and subsequent AXI4-Stream DMA transfers.