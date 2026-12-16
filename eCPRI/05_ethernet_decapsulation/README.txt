## 05 - Ethernet Decapsulation

This module implements Ethernet decapsulation for eCPRI packets using 64-bit AXI4-Stream input and output interfaces.

The module validates the Ethernet header, removes the 14-byte header, and recovers the original 72-byte eCPRI packet.

### System Architecture

```text
RX AXI4-Stream (64-bit)
        ↓ 86 bytes
Ethernet Decapsulation
        ↓ 72 bytes
eCPRI Packet Parser
```

### Ethernet Header Validation

| Field | Size | Expected Value |
|---|---|---|
| Destination MAC | 6 bytes | 0x020000000002 |
| Source MAC | 6 bytes | Ignored |
| EtherType | 2 bytes | 0xAEFE |

Invalid Ethernet frames are discarded until `tlast` is asserted.

### AXI4-Stream Mapping

The module converts eleven Ethernet input beats into nine eCPRI output beats.

```text
Ethernet Frame  = 86 bytes (11 beats)
Ethernet Header = 14 bytes
--------------------------
eCPRI Packet    = 72 bytes (9 beats)
```

A 16-bit register stores the remaining two bytes from the previous input beat to perform byte realignment.

```verilog
assign m_tdata = {s_tdata[47:0], prev_data};

prev_data <= s_tdata[63:48];
```

### Decapsulation State Machine

| State | Description |
|---|---|
| HEADER_0 | Validate Destination MAC |
| HEADER_1 | Validate EtherType and store the first two eCPRI bytes |
| PAYLOAD | Recover and forward eCPRI data |
| DROP | Discard invalid Ethernet frames |

The module supports AXI4-Stream backpressure and continuous streaming without a full packet buffer.

### Simulation Verification

The module was verified through behavioral simulation in Vivado 2022.

```text
Input frame size   = 86 bytes
Output packet size = 72 bytes

Input beats        = 11
Output beats       = 9

First output beat  = 0x0000010044000010
Last output beat   = 0xF0FF0F00F1FF0E00

Final s_tkeep      = 0x3F
Final m_tkeep      = 0xFF
Final m_tlast      = 1

packet_count       = 1
error_count        = 0
```

The simulation confirms successful Ethernet header removal and recovery of the original eCPRI packet, establishing the foundation for full eCPRI TX/RX integration with the Xilinx 10G Ethernet Subsystem.