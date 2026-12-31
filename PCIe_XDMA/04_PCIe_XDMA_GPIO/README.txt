## 03 - PCIe XDMA IP Example Design

This project implements and verifies a PCIe Gen3 x4 DMA subsystem using the Xilinx XDMA IP with a 128-bit AXI4-Stream interface.

### XDMA Configuration

| Parameter | Value |
|---|---|
| FPGA | XCKU5P-2FFVB676I |
| PCIe Link | Gen3 x4 |
| Reference Clock | 100 MHz |
| AXI4-Stream Data Width | 128 bits |
| AXI Clock Frequency | 250 MHz |
| H2C / C2H Channels | 1 / 1 |
| AXI4-Lite Master | Enabled |
| MSI | 1 vector |
| Descriptor Bypass | Disabled |

### Simulation Architecture

Host Memory
    ↓
PCIe Root Port
    ↓
XDMA H2C Engine
    ↓
AXI4-Stream Loopback
    ↓
XDMA C2H Engine
    ↓
Host Memory

The H2C engine reads data from host memory, while the C2H engine writes the loopback data back to host memory.

### Simulation Verification

Behavioral simulation was performed using Vivado 2022.2.

- Successful PCIe link initialization.
- Correct AXI clock and reset operation.
- Successful H2C and C2H data transfers.
- Matching AXI4-Stream loopback data.
- Correct TVALID, TREADY, TKEEP, and TLAST behavior.

PCIe Link Up   ≈ 119.26 µs
AXI Clock      = 250 MHz
AXI Data Width = 128 bits
Bytes per Beat = 16 bytes
TKEEP          = 0xFFFF

The simulation establishes the foundation for custom AXI4-Lite register control, AXI4-Stream data processing, and PCIe DMA integration with user-defined RTL.