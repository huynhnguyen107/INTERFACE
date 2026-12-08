## 09 - Full CPRI TX/RX Integration

This project integrates all previously developed CPRI modules into a complete transmitter and receiver system operating at the CPRI Option 7 line rate of 9.8304 Gbps.

The complete TX/RX architecture is implemented on the AMD Kria KR260 using a GTH transceiver in RAW mode and an SFP+ optical loopback.

### Transmitter

```text
CPRI Frame Generator
        ↓ 128-bit
8B/10B Word Encoder
        ↓ 160-bit
TX Asynchronous FIFO
        ↓ 160-bit
TX Gearbox (160 → 80 bits)
        ↓ 80-bit
GTH Transmitter
```

### Optical Link

```text
GTH TX
   ↓
SFP+ Optical Transmitter
   ↓
Optical Loopback
   ↓
SFP+ Optical Receiver
   ↓
GTH RX
```

### Receiver

```text
GTH Receiver
        ↓ 80-bit
RX Bit and Word Alignment
        ↓ 80-bit
RX Gearbox (80 → 160 bits)
        ↓ 160-bit
RX Asynchronous FIFO
        ↓ 160-bit
8B/10B Word Decoder
        ↓ 128-bit
CPRI Frame Receiver
        ↓
Recovered IQ Data
```

Asynchronous FIFOs are used to handle clock domain crossing between the CPRI processing logic and the GTH transceiver.

```text
CPRI processing clock: 61.44 MHz
GTH user clock:       122.88 MHz
Serial line rate:       9.8304 Gbps
```

A custom RX alignment module detects the K28.5 synchronization pattern using a 160-bit sliding window and restores the correct bit and word boundaries before decoding.

### Hardware Verification

The complete system was verified through behavioral simulation and hardware testing using Vivado ILA and VIO.

Hardware verification results:

- Successful SFP+ optical loopback at 9.8304 Gbps.
- Successful clock domain crossing using asynchronous FIFOs.
- Successful bit and word alignment with a detected offset of 5 bits(depends).
- Successful 8B/10B decoding and CPRI frame synchronization.
- Correct word, basic frame, and hyperframe indices.
- Zero recorded frame errors during the observed hardware test.
- Correct recovery of the transmitted IQ test pattern.

```text
sync_locked       = 1
frame_error_count = 0
bit_locked        = 1
bit_offset        = 5

I = sample_counter
Q = ~sample_counter
```

The hardware results demonstrate successful end-to-end CPRI frame transmission, synchronization, decoding, and IQ data recovery over a real optical link.