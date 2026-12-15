## 03 - eCPRI Packet Parser

This module implements an eCPRI packet parser for Message Type 0 (IQ Data Transfer) using a 64-bit AXI4-Stream input interface.

The module extracts the eCPRI header, validates the packet structure, and recovers the original IQ samples.

The system architecture is organized as:

```text
AXI4-Stream (64-bit)
        ↓
eCPRI Packet Parser
        ↓
Header Extraction and Validation
        ↓
PC_ID / SEQ_ID / IQ Data Recovery
        ↓
IQ Data Checker
```

### eCPRI Packet Structure

The parser receives a fixed-length eCPRI packet consisting of nine 64-bit AXI4-Stream beats:

```text
Common Header =  4 bytes
PC_ID         =  2 bytes
SEQ_ID        =  2 bytes
IQ Data       = 64 bytes
-------------------------
Total         = 72 bytes
```

The first beat contains the Common Header, PC_ID, and SEQ_ID. The remaining eight beats contain 16 complex IQ samples.

### Header Extraction and Validation

The parser validates the following header fields:

| Field | Size | Expected Value |
|---|---|---|
| Protocol Revision | 4 bits | 0x1 |
| Reserved | 3 bits | 0x0 |
| Concatenation | 1 bit | 0 |
| Message Type | 8 bits | 0x00 |
| Payload Size | 16 bits | 0x0044 |
| PC_ID | 16 bits | 0x0001 |
| SEQ_ID | 16 bits | Extracted from packet |

The received byte order is converted from AXI4-Stream byte lanes to the original header and IQ values.

### IQ Data Recovery

Each valid payload beat contains two complex IQ samples:

```text
Beat 0 : Common Header + PC_ID + SEQ_ID
Beat 1 : I0  + Q0  + I1  + Q1
Beat 2 : I2  + Q2  + I3  + Q3
...
Beat 8 : I14 + Q14 + I15 + Q15
```

The recovered IQ data is provided through four 16-bit outputs:

```text
i0[15:0]
q0[15:0]
i1[15:0]
q1[15:0]
iq_valid
```

### Parser State Machine

The packet parser uses three states:

| State | Description |
|---|---|
| HEADER | Extract and validate the eCPRI header |
| PAYLOAD | Recover IQ samples from beats 1–8 |
| DROP | Discard the remaining beats of an invalid packet until tlast |

```text
HEADER → PAYLOAD → HEADER
   ↓         ↓
   └─ DROP ──┘
```

The parser checks the packet length, byte validity (`tkeep`), and packet termination (`tlast`).

### AXI4-Stream Handshake

The parser supports AXI4-Stream backpressure.

```text
Input transfer = tvalid && tready
IQ transfer    = iq_valid && iq_ready
```

### Simulation Verification
The successful simulation establishes the foundation for subsequent Ethernet encapsulation, decapsulation, and full eCPRI TX/RX integration with the Xilinx 10G Ethernet Subsystem.