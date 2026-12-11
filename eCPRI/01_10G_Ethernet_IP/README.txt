## 01 - 10G Ethernet Subsystem

This project implements and verifies a 10G Ethernet communication system on the AMD Kria KR260 using the Xilinx 10G/25G Ethernet Subsystem IP (v4.1).

The Ethernet subsystem includes:

- 10G Ethernet MAC
- 64B/66B encoding and decoding
- Scrambler and descrambler
- PCS/PMA
- GTH transceiver
- 64-bit AXI4-Stream TX/RX interfaces

The system architecture is organized as:

```text
Packet Generator
        ↓
TX AXI4-Stream (64-bit)
        ↓
TX Ethernet MAC
        ↓
TX PCS/PMA + GTH
        ↓
SFP+ Optical Loopback
        ↓
RX PCS/PMA + GTH
        ↓
RX Ethernet MAC
        ↓
RX AXI4-Stream (64-bit)
        ↓
Packet Monitor
```

Main configuration:

```text
Ethernet data rate : 10 Gbps
Serial line rate   : 10.3125 Gbps
Reference clock    : 156.25 MHz
AXI-Stream width   : 64 bits
Transceiver        : GTH (X0Y6)
Line coding        : 64B/66B
Loopback mode      : External optical loopback
```

The Xilinx Example Design was modified to support the KR260 board, including board-specific XDC constraints, clock generation, SFP+ transmitter enable, and VIO-based control and monitoring.

The system was verified on real hardware using a 10Gtek SFP+ transceiver and a Bucacoz optical loopback cable.

Two transmission modes were tested:

- Fixed packet transmission (20 packets).
- Continuous packet transmission.

Hardware verification results:

```text
gtpowergood_out_0   = 1
rx_gt_locked_led_0  = 1
rx_block_lock_led_0 = 1
completion_status  = 0x01 (fixed packet test PASS)
```

In continuous transmission mode, both GT lock and 64B/66B block lock were maintained during the observed hardware test.

The successful hardware verification establishes the 10G Ethernet transport foundation for subsequent eCPRI packet generation, parsing, and IQ data transmission.