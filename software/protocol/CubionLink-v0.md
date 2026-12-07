# CubionLink Protocol — v0 Specification DRAFT (revision v0.2, 2026-12-07)

> The software protocol that runs over the CFC connector.  
> This protocol CAN evolve — it just must stay backward compatible.

**What changed in v0.2** (all backward compatible with v0): π depth = the year − 2000, with a common increment instant and the depth as a
date (§ Magic number); a reference file of 9,080 digits of π; a `PI` packet carrying the digits beyond 16; the checksum algorithm and the
packet type codes fixed; transports other than RS-485 (ESP-NOW, UDP, USB serial, BLE); the docking sequence after `HELLO`; a UID fallback
for boards without an ID ROM; the depth always shown on a screen. CubionLink is the base layer of the **xion**: what happens between cubes.

---

## Overview

CubionLink is the protocol by which cubes:
1. Discover each other when connected
2. Share resources (CPU, RAM, GPU, sensors, storage)
3. Route data across a cube mesh
4. Handle cube insertion and removal gracefully

---

## Layer stack

```
[ Application / SDK ]
[ Resource Sharing Layer ]
[ Routing Layer ]
[ Discovery Layer ]
[ Physical: CFC TX/RX pins — RS-485 half-duplex per face ]
```

**Transport-independent (v0.2):** RS-485 on the CFC faces is the reference physical layer, but the same packets run unchanged over any
link that carries bytes: ESP-NOW (radio, ESP8266/ESP32), UDP on a LAN, USB serial, BLE. "Nothing in between": two cubes speak CubionLink
directly, whatever carries it.

**Why RS-485:** CubionLink requires a peer-to-peer bus with no master/slave hierarchy. I²C is fundamentally a master/slave protocol and is incompatible with Cubion's decentralized philosophy. RS-485 allows any node to initiate, handles multi-point, and is battle-tested for 40+ years. Each CFC face has its own independent RS-485 pair (TX/RX) — 6 independent buses per cube, one per face.

---

## Discovery (Layer 1)

### On connection
When a new face connection is detected (voltage on ID pins):

1. Both cubes send `HELLO` packet simultaneously
2. `HELLO` contains: cube UID (128-bit), CFC version, protocol version, resource table
3. Each cube stores neighbor info for that face
4. If both sides support higher protocol version → negotiate up

### HELLO packet format (v0)
```
[MAGIC: 0x3141592653589793] [PI_DEPTH: 1 byte] [CFC_VERSION: 1 byte] [PROTOCOL_VERSION: 1 byte] [UID: 16 bytes] [RESOURCES: 8 bytes] [CHECKSUM: 2 bytes]
```

### Magic number — π

The magic constant is the first 16 significant digits of π, stored as a fixed 8-byte field:
```
MAGIC = 0x3141592653589793
```

The `PI_DEPTH` field (1 byte) declares how many digits of π the sending cube verifies during handshake.

**One digit per year (v0.2 rule): `PI_DEPTH = year − 2000`.** In 2000 there were no digits; 2026 → 26; 2027 → 27; 9077 → 7,077.

```
PI_DEPTH = 26  → 2026: verifies 31415926535897932384626433
PI_DEPTH = 27  → from 2027-01-01 00:00 (Europe/Zurich), every cube at the same instant
```

- **The same instant for every cube:** the increment happens on January 1st at 00:00, Europe/Zurich time (2026-12-31T23:00:00Z for 2027),
  for all cubes at once.
- **The depth is stored and dates the cube:** a cube keeps its depth in non-volatile memory and adds one digit **only if it crosses the
  New Year powered on and time-synchronised** (NTP or any trusted clock). A cube that was off or forgotten keeps its number: a xerbot that
  still says 27 in 2029 has been asleep since 2027. The digit count is the cube's age stamp. A firmware or spec update may bring it level.
- **Its own clock:** each cube counts with its own clock (proper time). A cube that travels (acceleration, time dilation) drifts from the
  Earth count, and the difference is meaningful: it measures the journey.
- **Always visible:** a cube with a display always shows its current digit count (and the year); one without a display exposes it on its
  status interface.
- **Digits kept:** every implementation keeps at least 9,077 digits of π (enough until the year 9077). Reference: `pi-9080.txt` next to
  this spec (9,080 digits, the leading 3 included, no decimal point; computed with Machin's and Chudnovsky's formulas, which agree).
- **Beyond 16 digits:** the 8-byte `MAGIC` carries 16 digits. When the common depth exceeds 16, each side sends a `PI` packet (type
  `0x04`) right after `HELLO`, carrying its depth (2 bytes, big-endian) and the digits 17 to `depth` in ASCII (as many as fit in one frame);
  the receiver checks them up to the common depth. A wrong digit = no docking.
- **The 1-byte field saturates at 255** (year 2255). The `PI` packet already carries the full depth on 2 bytes; a future protocol version
  will widen the `HELLO` field.

Two cubes negotiate down to the lowest common `PI_DEPTH` — a 2027 cube and a 2087 cube can still talk. The older cube is simply less
precise. (The v0 draft table, "7 → year 1", is superseded by this rule; it was one digit per year too.)

**Why π:**
A constant that never changes. That exists independent of any human convention, any standard body, any company.
Every cube that has ever existed, and every cube that will ever exist, opens its first message with π.
The network converges toward infinite precision — exactly like π itself.

### Checksum and length (v0.2)

`CHECKSUM` = CRC-16/CCITT-FALSE (polynomial 0x1021, initial value 0xFFFF, no reflection, no final XOR) over the 35 bytes before it,
big-endian. A `HELLO` is exactly 37 bytes; this is how it is told apart from the other packets, which all start with
`[MAGIC][TYPE][TTL][SRC_UID][DST_UID]` (42 bytes of header).

### Packet types (v0.2)

| `TYPE` | packet | payload |
|---|---|---|
| — | `HELLO` | (its own format, 37 bytes) |
| `0x02` | `HEARTBEAT` | none; every 100 ms |
| `0x03` | `GOODBYE` | the UID that left (16 bytes) |
| `0x04` | `PI` | depth (2 bytes) + digits 17… (ASCII) |
| `0x10` | `RESOURCE_REQ` | see Layer 3 |
| `0x11` / `0x12` | `RESOURCE_ACK` / `RESOURCE_NACK` | see Layer 3 |
| `0x20` / `0x21` / `0x22` | `PWR_REQ` / `PWR_ACK` / `PWR_NACK` | see the power negotiation in `hardware/connector-spec/CFC-v0.1.md` |
| `0x80`–`0xFF` | reserved for experiments | |

A receiver ignores types it does not know (forward compatibility).

### After HELLO: the docking sequence (v0.2)

Two cubes dock in this order, always:

0. **π** — `HELLO` (and `PI` beyond 16 digits) on both sides at once; down to the common depth. π is recognition and a link-quality check
   (a single bit error breaks the sequence), **not** proof of identity.
1. **Contact** — nothing strong is powered; the ID bus answers at 3.3 V.
2. **Who are you** — each side gives its identity (the 128-bit UID, its public key, its size, the orientation read on the face) and proves
   it with a signature (◇ ed25519). Until then, the UID is only an identifier (see UID Security).
3. **Energy** — `PWR_REQ` / `PWR_ACK` / `PWR_NACK` (CFC v0.1), extended per pin group: what each side gives and takes (voltage, current). A pin group is powered only if
   both sides agree and the orientation is right (never 24 V on a 3.3 V pin). Resettable fuse per group. Rule: do no harm.
4. **The catalogue** — the 8-byte resource table, then the detailed list of every input and output: name, direction, type and unit, rate,
   and its glyph. A light module announces "output, colour, 60 Hz"; a gyroscope "input, angular velocity, rad/s, 200 Hz".
5. **The nexus** — who it belongs to, in which zone; then streams and commands start, with UID routing, the 100 ms heartbeat and
   `GOODBYE`.

A cube made of several cubes announces itself **as one** from the outside (its catalogue = the sum of its parts): the fractal zoom.

### Resource table (8 bytes, v0)
```
bit 0-3:   CPU cores (0-15)
bit 4-7:   RAM tier (0=none, 1=<1MB, 2=<1GB, 3=<8GB, 4=<64GB, ...)
bit 8-11:  Storage tier (same scale)
bit 12:    GPU present
bit 13:    Display present
bit 14:    Sensor present
bit 15:    Power source capable
bit 16-63: Reserved (must be 0 in v0, ignored by v0 receivers)
```

---

## Routing (Layer 2)

Each cube maintains a **face routing table**: for each of its 6 faces, what UIDs are reachable through it.

Packets include destination UID. Each cube forwards to the face whose routing table contains the destination.

This is intentionally simple — no central router, no configuration.

---

## Resource Sharing (Layer 3)

Resources are **advertised, not assigned**.  
Any cube can request to use another cube's resource.  
The owning cube accepts or rejects.

### Request packet
```
[TYPE: RESOURCE_REQ] [TARGET_UID: 16 bytes] [RESOURCE_TYPE: 1 byte] [AMOUNT: 4 bytes]
```

### Resource types (v0)
- `0x01` — RAM (amount in KB)
- `0x02` — CPU time (amount in % × 10)
- `0x03` — Storage (amount in KB)
- `0x04` — GPU (reserved)
- `0xFF` — Power (amount in mA)

---

## Disconnection

Two cases:

**Graceful disconnection** (cube is still powered, intentional removal):
1. Cube sends `GOODBYE [UID]` on all connected faces before powering down
2. Neighbors propagate `GOODBYE` through the mesh
3. Claimed resources released, routing tables updated

**Abrupt disconnection** (cable pulled, power loss — the common case):
The disconnected cube **cannot** send anything — it has no power. Instead:
1. Each neighbor detects signal loss on that face (timeout: 500ms of no heartbeat)
2. The neighbor that detects the loss originates `GOODBYE [lost_UID]` on all its other faces
3. Mesh propagates and recovers

**Heartbeat:** every cube sends a `HEARTBEAT [UID]` on each connected face every 100ms. Missing 5 consecutive heartbeats (500ms) triggers abrupt-disconnect handling.

**Goal:** zero crash on hot-unplug.

---

## Loop Prevention

In a mesh, packets can loop indefinitely (A→B→C→A). CubionLink uses a **TTL field** in every packet header:

```
[MAGIC] [TYPE] [TTL: 1 byte] [SRC_UID: 16 bytes] [DST_UID: 16 bytes] [PAYLOAD...]
```

- TTL starts at `64` on packet creation
- Each cube that forwards a packet decrements TTL by 1
- TTL = 0 → packet dropped, not forwarded
- Additionally: each cube keeps a **seen packet cache** (SRC_UID + packet sequence number, last 64 entries). Duplicate packets are dropped immediately.

---

## UID Security

The ID bus uses a read-only ROM (e.g. DS28E07 or equivalent). UIDs are 128-bit and assigned at manufacture. Since the ROM is passive and readable, UIDs can technically be cloned.

**UID without an ID ROM (v0.2):** a board with no DS28E07 (a development board, a radio-only cube) builds its UID from its network MAC
(6 bytes) and its chip identifier (4 bytes), zero-padded, last byte = a family code. It is a weaker identifier, never a credential.

**v0 position:** UIDs are identifiers, not authentication tokens. Do not use UID alone to grant trust or access. For security-sensitive applications, authentication must happen at a higher layer (e.g. challenge-response over the data channel).

A future CFC version may include a cryptographic ID chip (e.g. ATECC608). This must remain backward compatible — a v0 cube without crypto must still be able to join a mesh, with the understanding that it is unverified.

---

## Multi-face Resource Arbitration

A cube connected on multiple faces may receive conflicting resource requests simultaneously (two cubes both requesting 80% CPU at the same time).

**Rule:** first valid `RESOURCE_REQ` received wins. The cube processes requests in arrival order per face. If total requested exceeds available, the cube responds `RESOURCE_NACK [AVAILABLE_AMOUNT]` with what's left.

Requesting cubes must handle `NACK` gracefully — retry with lower amount or find another cube.

No global arbitration layer exists. This is intentional — decentralized, no single point of failure.

---

## Timing Specification

| Event | Timeout |
|-------|---------|
| HELLO response | 200ms — if no response, face is considered unconnected |
| Heartbeat interval | 100ms |
| Abrupt disconnect detection | 500ms (5 missed heartbeats) |
| RESOURCE_REQ response | 100ms — if no response, treat as NACK |
| Power negotiation response | 50ms |

---

## CFC Version vs Protocol Version

These are independent versioning axes:

- **CFC version** = physical connector spec (hardware)
- **CubionLink version** = software protocol

A CFC v2 connector can run CubionLink v0. A CFC v1 connector can run CubionLink v3.

The `HELLO` packet declares both independently:
```
[MAGIC: 0x3141592653589793] [PI_DEPTH: 1 byte] [CFC_VERSION: 1 byte] [PROTOCOL_VERSION: 1 byte] [UID: 16 bytes] [RESOURCES: 8 bytes] [CHECKSUM: 2 bytes]
```

When two cubes connect, they negotiate down to the lowest common version on each axis independently.

---

*CubionLink v0 — Cubion Project — MIT License*

---

## Implementations

- **Reference firmware (v0.2), ESP8266 over ESP-NOW:** `HELLO` with π, the `PI` packet, depth from the clock with the New Year rule,
  heartbeat and `GOODBYE`, the depth on an I²C OLED. Built with PlatformIO (the ESP8266 has no maintained Rust toolchain).
- **Rust (planned):** `clp` (the protocol, `no_std`) and `coeur` (a minimal node), shared by microcontrollers (ESP32-C3, RP2040, SAMD21),
  Linux boards, PCs, the browser (WebAssembly) and phones.
