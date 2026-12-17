## 07 - Full eCPRI Hardware Integration

This project implements an end-to-end eCPRI over 10G Ethernet communication system on the AMD Kria KR260 using the Xilinx 10G/25G Ethernet Subsystem IP (v4.1).

The eCPRI transmitter and receiver developed in Parts 02–06 are integrated with the Ethernet subsystem and verified on real hardware through external SFP+ optical loopback.

### System Architecture

```text
eCPRI Packet Generator
        ↓ 72 bytes
Ethernet Encapsulation
        ↓ 86 bytes
TX AXI4-Stream (64-bit)
        ↓
TX Ethernet MAC + PCS/PMA + GTH
        ↓
SFP+ Optical Loopback
        ↓
RX Ethernet MAC + PCS/PMA + GTH
        ↓
RX AXI4-Stream (64-bit)
        ↓ 86 bytes
Ethernet Decapsulation
        ↓ 72 bytes
eCPRI Packet Parser
        ↓
IQ Data Checker
```

### Hardware Configuration

| Parameter | Configuration |
|---|---|
| FPGA Platform | AMD Kria KR260 |
| Development Tool | Vivado 2022.2 |
| Ethernet IP | Xilinx 10G/25G Ethernet Subsystem |
| Ethernet Data Rate | 10 Gbps |
| Serial Line Rate | 10.3125 Gbps |
| Reference Clock | 156.25 MHz |
| AXI4-Stream Width | 64 bits |
| Transceiver | GTH (X0Y6) |
| Line Coding | 64B/66B |
| Optical Module | 10Gtek SFP+ |
| Loopback | Bucacoz External Optical Loopback |

### Packet Configuration

```text
eCPRI Message Type = 0x00 (IQ Data Transfer)
EtherType          = 0xAEFE
Destination MAC    = 0x020000000002
Source MAC         = 0x020000000001

IQ samples/packet  = 16
IQ data size       = 64 bytes
eCPRI packet size  = 72 bytes (9 beats)
Ethernet frame     = 86 bytes (11 beats, excluding FCS)
```

### Hardware Integration

The Xilinx Example Design was modified to integrate the custom eCPRI TX/RX data path while retaining the Ethernet MAC, PCS/PMA, transceiver, and clocking infrastructure.

The transmitter and receiver operate in separate clock domains.

| Clock Domain | Clock Signal | Frequency |
|---|---|---|
| TX | tx_clk_out_0 | 156.25 MHz |
| RX | rx_core_clk_0 | 156.25 MHz |

VIO is used to control packet transmission and system reset. ILA is used to capture and monitor AXI4-Stream signals, packet counters, and recovered IQ samples.

### Hardware Verification

Three eCPRI packets were transmitted through the external SFP+ optical loopback and successfully recovered by the receiver.

The recovered IQ samples were verified against the original test pattern.

```verilog
I = sample_counter;
Q = ~I;
```

Hardware verification results captured using Vivado ILA:

```text
Transmitted packets  = 3
Received packets     = 3
IQ samples/packet    = 16
Total IQ samples     = 48

packet_count         = 3
sample_count         = 48
packet_error_count   = 0
iq_error_count       = 0

Final RX tkeep       = 0x3F
Final RX tlast       = 1
```

The hardware test confirms:

- Successful eCPRI packet generation and Ethernet encapsulation.
- Successful transmission and reception over a 10G optical Ethernet link.
- Correct Ethernet decapsulation and eCPRI header recovery.
- Correct IQ sample reconstruction across successive packets.
- No detected packet or IQ data errors during the test.

### Conclusion

The project demonstrates a complete FPGA-based eCPRI over Ethernet Layer 2 communication system, from custom RTL design and behavioral simulation to hardware verification on the AMD Kria KR260.

The implementation covers packet generation, parsing, Ethernet encapsulation and decapsulation, AXI4-Stream data transfer, high-speed optical communication, and end-to-end IQ data verification.