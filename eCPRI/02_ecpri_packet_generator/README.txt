## 02 - eCPRI Packet Generator

This module implements an eCPRI packet generator using Message Type 0 (IQ Data Transfer) with a 64-bit AXI4-Stream output interface.

The system architecture is organized as:

```text
IQ Data Generator
        ↓ 64-bit IQ data
eCPRI Packet Generator
        ↓
AXI4-Stream (64-bit)
```

The eCPRI packet consists of a 4-byte Common Header followed by a 68-byte payload.

### eCPRI Common Header

| Field | Size | Value |
|---|---|---|
| Protocol Revision | 4 bits | 0x1 |
| Reserved | 3 bits | 0x0 |
| Concatenation | 1 bit | 0 |
| Message Type | 8 bits | 0x00 |
| Payload Size | 16 bits | 0x0044 |

### eCPRI Payload

| Field | Size | Description |
|---|---|---|
| PC_ID | 16 bits | Fixed value: 0x0001 |
| SEQ_ID | 16 bits | Incremented after each packet |
| IQ Data | 512 bits | 16 complex IQ samples |

For testing, each complex IQ sample contains two 16-bit components:

```text
1 IQ sample = I[15:0] + Q[15:0] = 32 bits

I = sample_counter
Q = ~I
```

The complete eCPRI packet size is calculated as:

```text
Common Header =  4 bytes
PC_ID         =  2 bytes
SEQ_ID        =  2 bytes
IQ Data       = 64 bytes
-------------------------
Total         = 72 bytes
```

### AXI4-Stream Mapping

Each eCPRI packet is transmitted using nine 64-bit AXI4-Stream beats:

```text
Beat 0 : Common Header + PC_ID + SEQ_ID
Beat 1 : I0  + Q0  + I1  + Q1
Beat 2 : I2  + Q2  + I3  + Q3
...
Beat 8 : I14 + Q14 + I15 + Q15
```

Main interface signals:

```text
tdata[63:0]
tkeep[7:0]
tvalid
tready
tlast
```

The packet generator supports AXI4-Stream backpressure. The beat index and IQ sample counter are updated only when a valid transfer occurs:

```text
Transfer = tvalid && tready
```

When `tready = 0`, the packet data and transmission state remain unchanged.

### Simulation Verification

The module was verified through behavioral simulation in Vivado 2022.

Simulation results:

- Correct eCPRI Common Header generation.
- Correct payload size and PC_ID.
- Nine valid transfers per packet.
- Correct IQ sample generation.
- Correct SEQ_ID increment after each completed packet.
- Correct assertion of `tlast` on the final beat.
- Successful AXI4-Stream backpressure handling.

```text
Packet 0: SEQ_ID = 0, IQ samples 0–15
Packet 1: SEQ_ID = 1, IQ samples 16–31

tkeep = 0xFF during valid transmission
```

The successful simulation establishes the foundation for subsequent eCPRI packet parsing, Ethernet encapsulation, and integration with the Xilinx 10G Ethernet Subsystem.