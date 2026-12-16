## 06 - Full eCPRI TX/RX Integration

This project integrates the eCPRI transmitter and receiver developed in Parts 02–05 using 64-bit AXI4-Stream interfaces.

The complete data path is verified through RTL loopback simulation before hardware integration with the Xilinx 10G Ethernet Subsystem.

### System Architecture

```text
eCPRI Packet Generator
        ↓ 72 bytes
Ethernet Encapsulation
        ↓ 86 bytes
Ethernet Decapsulation
        ↓ 72 bytes
eCPRI Packet Parser
        ↓
IQ Data Checker
```

### Integrated Modules

| Module | Description |
|---|---|
| eCPRI Packet Generator | Generate Type 0 eCPRI packets containing IQ samples |
| Ethernet Encapsulation | Insert a 14-byte Ethernet header |
| Ethernet Decapsulation | Validate and remove the Ethernet header |
| eCPRI Packet Parser | Extract header fields and recover IQ samples |
| IQ Data Checker | Verify the recovered IQ data |

### Packet Configuration

```text
eCPRI Message Type = 0x00
EtherType          = 0xAEFE
AXI4-Stream width  = 64 bits

IQ samples/packet  = 16
IQ data size       = 64 bytes
eCPRI packet size  = 72 bytes (9 beats)
Ethernet frame     = 86 bytes (11 beats)
```

### IQ Data Verification

The IQ Data Checker verifies the recovered samples against the original test pattern.

```verilog
I = sample_counter;
Q = ~I;
```

Each successful IQ transfer contains two complex samples.

```verilog
if (iq_valid && iq_ready)
    sample_count <= sample_count + 32'd2;
```

Two counters are implemented for monitoring.

| Signal | Width | Description |
|---|---|---|
| sample_count | 32 bits | Total number of received IQ samples |
| error_count | 32 bits | Number of IQ transfers containing mismatches |

### Simulation Verification

The integrated system was tested through behavioral simulation in Vivado 2022.2 using direct AXI4-Stream loopback between Ethernet Encapsulation and Ethernet Decapsulation.

The testbench is configured to transmit 100 eCPRI packets with the following expected results.

```text
Number of packets  = 100
IQ samples/packet  = 16
Total IQ samples   = 1600

sample_count       = 1600
error_count        = 0
```

The observed waveform confirms correct IQ sample recovery and continuous sample counter progression across successive packets with no detected IQ errors.

This integration establishes the foundation for hardware implementation on the AMD Kria KR260 using the Xilinx 10G Ethernet Subsystem and external SFP+ optical loopback.