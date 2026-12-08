## 11 - CPRI RX Bit Alignment

This module performs bit and word alignment on the 80-bit raw data received from the GTH transceiver before 8B/10B decoding.

Since the GTH transceiver operates in RAW mode, the received data may not be aligned with the original 10-bit encoded symbols.

Two consecutive 80-bit words are combined into a 160-bit sliding window:

```text
Previous 80-bit word + Current 80-bit word
                    ↓
           160-bit sliding window
```

This allows the synchronization pattern to be detected even when it crosses the boundary between two consecutive 80-bit words.

The synchronization pattern consists of one K28.5 control symbol followed by two D0.0 data symbols:

```text
K28.5 + D0.0 + D0.0 = 30-bit sync pattern
```

Both running disparity configurations are supported:

```text
RD-: 0011111010_0110001011_0110001011
RD+: 1100000101_1001110100_1001110100
```

All 80 possible alignment positions are checked in parallel. Once the synchronization pattern is detected, the corresponding bit offset is stored and used to extract the aligned 80-bit data.

```text
160-bit sliding window
          ↓
30-bit sync pattern detection
          ↓
Bit offset calculation
          ↓
Alignment lock
          ↓
Aligned 80-bit data
```

The aligned data is continuously forwarded to the RX gearbox:

```text
GTH RX (80-bit)
        ↓
RX Bit Alignment
        ↓
RX Gearbox (80 → 160 bits)
        ↓
RX Async FIFO
        ↓
8B/10B Word Decoder
        ↓
CPRI Frame Receiver
```

Main outputs:

```text
data_out[79:0]
data_valid_out
bit_locked
bit_offset[6:0]
```

The module was verified through behavioral simulation and hardware testing on the AMD Kria KR260 using an SFP+ optical loopback at 9.8304 Gbps.

Hardware testing successfully detected a 5-bit offset and achieved both bit and word alignment. The CPRI Frame Receiver achieved synchronization with zero recorded frame errors and correctly recovered the transmitted IQ test pattern.