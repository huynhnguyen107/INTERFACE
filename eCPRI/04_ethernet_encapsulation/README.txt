## 04 - Ethernet Encapsulation

This module implements Ethernet encapsulation for eCPRI packets using 64-bit AXI4-Stream input and output interfaces.

The module inserts a 14-byte Ethernet header before the eCPRI packet and performs byte shifting to maintain continuous data transmission across 64-bit AXI4-Stream beats.

The system architecture is organized as:

```text
eCPRI Packet Generator
        ↓ 72 bytes
AXI4-Stream (64-bit)
        ↓
Ethernet Encapsulation
        ↓ 86 bytes
AXI4-Stream (64-bit)
```

### Ethernet Frame Format

| Field | Size | Value |
|---|---|---|
| Destination MAC | 6 bytes | 0x020000000002 |
| Source MAC | 6 bytes | 0x020000000001 |
| EtherType | 2 bytes | 0xAEFE |
| eCPRI Packet | 72 bytes | Output from Part 02 |

The complete Ethernet frame size before FCS insertion is calculated as:

```text
Ethernet Header = 14 bytes
eCPRI Packet    = 72 bytes
--------------------------
Total           = 86 bytes
                = 688 bits
```

Preamble, SFD, FCS, and interframe gap are handled by the Xilinx Ethernet MAC during hardware integration.

### AXI4-Stream Mapping

Since the 14-byte Ethernet header is not aligned with the 64-bit AXI4-Stream interface, byte shifting is required.

The module converts nine input beats into eleven output beats:

| Beat | Data Mapping | tkeep |
|---|---|---|
| 0 | Destination MAC (6B) + Source MAC (2B) | 0xFF |
| 1 | Source MAC (4B) + EtherType (2B) + eCPRI (2B) | 0xFF |
| 2–9 | Previous data (6B) + Current data (2B) | 0xFF |
| 10 | Remaining eCPRI data (6B) | 0x3F |

```text
9 input beats  = 72 bytes
11 output beats = 10 × 8 + 6 = 86 bytes
```

The final output beat contains six valid bytes, with `tkeep = 0x3F` and `tlast = 1`.

### Byte Shifting

A 48-bit register is used to store the remaining six bytes from the previous input beat.

During payload transmission, the output data is constructed as:

```verilog
m_tdata = {s_tdata[15:0], prev_data};
```

The register is updated after each successful input transfer:

```verilog
prev_data <= s_tdata[63:16];
```

This mechanism preserves the original byte order while inserting the Ethernet header.

### Encapsulation State Machine

The module uses a four-state FSM implemented with `state` and `next_state` logic.

| State | Description |
|---|---|
| HEADER_0 | Transmit the first eight Ethernet header bytes |
| HEADER_1 | Transmit the remaining six header bytes and the first two eCPRI bytes |
| PAYLOAD | Combine previous 48-bit data with current 16-bit data |
| TAIL | Transmit the remaining six bytes and assert tlast |

```text
HEADER_0 → HEADER_1 → PAYLOAD → TAIL
    ↑                            |
    └────────────────────────────┘
```

The FSM is organized into sequential logic, next-state logic, and combinational output logic.

### AXI4-Stream Handshake

The module supports AXI4-Stream backpressure on both input and output interfaces.

```text
Input transfer  = s_tvalid && s_tready
Output transfer = m_tvalid && m_tready
```

The state and buffered data are maintained when the downstream interface is not ready.

### Simulation Verification
```text
Input packet size  = 72 bytes
Output frame size  = 86 bytes

First output beat  = 0x0002020000000002
Final tkeep        = 0x3F
Final tlast        = 1

beat_count         = 11
packet_count       = 1
```

The current implementation assumes full-width input beats with `s_tkeep = 0xFF`, matching the fixed-length eCPRI Packet Generator.

The successful simulation establishes the foundation for subsequent Ethernet decapsulation and full eCPRI TX/RX integration with the Xilinx 10G Ethernet Subsystem.