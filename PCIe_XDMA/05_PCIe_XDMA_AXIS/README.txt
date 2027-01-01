## 05 - PCIe XDMA AXI-Stream Hardware Loopback

This project implements and verifies bidirectional PCIe DMA transfers between a Linux host and a Kintex UltraScale+ FPGA using the Xilinx XDMA IP and an AXI4-Stream Data FIFO.

### System Configuration

| Parameter | Value |
|---|---|
| Host | HP EliteDesk 800 G4 |
| FPGA | XCKU5P-2FFVB676I |
| PCIe Link | Gen3 x4 |
| AXI Clock Frequency | 250 MHz |
| AXI4-Stream Data Width | 128 bits |
| H2C / C2H Channels | 1 / 1 |
| Transfer Size | 4096 bytes |
| Operating System | Ubuntu 24.04.5 LTS |
| Linux Kernel | 7.0.0-56-generic |
| XDMA Driver | v2025.2.0 |

### Hardware Architecture

Host Memory (TX Buffer)
    ↓
XDMA H2C Engine
    ↓
AXI4-Stream Data FIFO
    ↓
XDMA C2H Engine
    ↓
Host Memory (RX Buffer)

The host application performs concurrent DMA transfers using POSIX threads and the XDMA character devices `/dev/xdma0_h2c_0` and `/dev/xdma0_c2h_0`.

A sequential 8-bit test pattern (0x00–0xFF) is repeated 16 times to generate a 4096-byte payload.

### Hardware Verification

Hardware verification was performed using Vivado 2022.2 ILA and a multithreaded Linux C application.

- Successful H2C and C2H DMA transfers.
- Correct AXI4-Stream FIFO loopback operation.
- AXI4-Stream handshake and data pattern observed through ILA.
- Successful byte-by-byte comparison of TX and RX buffers.

```text
AXI Data Width = 128 bits
Bytes per Beat = 16 bytes
Transfer Size  = 4096 bytes
Total Beats    = 256

H2C: 4096 / 4096 bytes
C2H: 4096 / 4096 bytes

DMA LOOPBACK PASS
```

The successful hardware verification establishes the foundation for DMA throughput benchmarking, latency analysis, and integration with custom RTL data-processing modules.