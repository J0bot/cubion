# Cubion Specifications

The index of every protocol and standard of the Cubion project: what each one is, its version and status, **what is frozen and must
never break**, what can evolve, and the backward compatibility rules. Read this before changing anything.

> The one rule above all rules: a cube made in 2027 must work with a cube made in 2127. If a change makes an existing cube stop working,
> it is rejected.

## Status words

| status | meaning |
|---|---|
| **draft** | written, open for discussion; may still change in breaking ways before ratification |
| **decided** | settled by the project; not yet ratified, but new work must follow it |
| **(proposed)** | an idea written down to be discussed; not a rule yet |
| **frozen** | ratified (v1.0 and up); only additive, backward compatible changes are allowed, forever |

Nothing is frozen yet: the CFC connector is frozen at its v1.0 ratification (see § Maintaining the standard).

---

## Overview

| # | standard | document | version | status |
|---|---|---|---|---|
| 1 | Sizes: the N × 16 mm rule | [`specs/SIZES.md`](specs/SIZES.md) | 1 | decided |
| 2 | CFC, the Cubion Face Connector | [`hardware/connector-spec/CFC-v0.1.md`](../hardware/connector-spec/CFC-v0.1.md) | v0.1 | draft (its 50 mm face is superseded by #1) |
| 3 | The bion standard: faces, glyphs, koins | [`specs/BION-STANDARD.md`](specs/BION-STANDARD.md) | v0 | partly decided, mostly proposed |
| 4 | CubionLink, the protocol | [`software/protocol/CubionLink-v0.md`](../software/protocol/CubionLink-v0.md) | protocol 0, document revision v0.2 (2026-12-07) | draft |
| 5 | π and `PI_DEPTH` | CubionLink § Magic number, [`pi-9080.txt`](../software/protocol/pi-9080.txt) | v0.2 rule | decided |
| 6 | The resource table | CubionLink § Resource table, Layer 3 | v0 | draft |
| 7 | Energy negotiation | CFC § Power negotiation, CubionLink § docking step 3 | v0 | draft |
| 8 | The UID | CubionLink § UID Security | v0.2 | draft |
| 9 | CubionLink v1 (layers, Rust core) | § 9 below | v1 | (proposed) |

---

## 1. Sizes: N × 16 mm

- **Version:** 1. **Status:** decided.
- **The rule:** a bion is 16 mm; a cubion is N × 16 mm for any N, the smallest that contains its object. A screen cubion takes the size of
  its screen (the screen is the face). Every bion and every cubion has a 16 mm bion corner at each of its 8 corners.
- **Must never break:** the 16 mm pitch; the 16 mm corner at the 8 corners.
- **Can evolve:** any N, new screen sizes, internal structure, how faces attach, plugions.
- **Backward compatibility:** legacy sizes (50 mm prototype, 100 and 104 mm chillout cubions) keep working mechanically; new designs
  use the grid. Different sizes join through a plugion.

## 2. CFC: the Cubion Face Connector

- **Version:** v0.1. **Status:** draft, open for input before ratification.
- **What it defines:** the mechanical face, the 25-pin grid (GND, PWR, DAT, TX, RX, ID), the electrical levels (5 V default, 12 V
  negotiated, 3 A per face, 3.3 V logic), ESD and hot plug, rotation invariance.
- **Must never break** (CFC § 5, frozen at v1.0):
  - the position of the connector area at the centre of the face;
  - the ground at the 4 corners;
  - the default power voltage (5 V): nothing higher without negotiation;
  - the ID bus: a 2027 cube must always be identifiable by a 2127 cube.
- **Superseded:** the 50 × 50 mm outer face, which CFC v0.1 listed as frozen, is replaced by the size rule (#1) before ratification. The
  connector of a 16 mm grid face is the bion standard (#3); CFC v0.1 already announced a separate "CFC Mini" spec for smaller cubes, with
  a backward compatible mode or a passive adapter.
- **Can evolve:** data speed, additional pins in reserved areas, the outer ring (antenna, optical, thermal, maker extensions clearly
  marked), power negotiation extensions.
- **Backward compatibility:**
  - a CFC v(N+1) face must connect to a CFC v(N) face with full basic functionality; advanced features only when both sides support them;
  - in v0, the DAT pins are reserved: not connected internally, never driven;
  - smaller form factors connect through an adapter: reduced bandwidth is acceptable, broken compatibility is not.

## 3. The bion standard

- **Version:** v0 (2026-12-04 / 05). **Status:** partly decided, mostly proposed.
- **Decided:** same glyph against same glyph; the glyph says what passes; koins (corners) = energy; portion (nested squares, centre) =
  data (GND, DATA+, DATA−, ID); ploxion (rhombus) = the app; tsoin face = for a tsoin; every size has 16 mm bion corners.
- **(proposed):** the trion, ion and wormion meanings; the 4 long diagonals = 4 signals; koins isolated and off by default, a polyfuse
  per koin; the keying notch; the heart of a bion (ESP32-C3, IMU, microSD, CAN transceiver, DS28E07).
- **Must never break (once ratified):** the decided glyph meanings; the ID readable before any koin is powered; koins off until both
  sides have announced themselves.
- **Can evolve:** the proposed glyphs, voltages per koin, the bus on the portion, the fabrication.
- **Open:** symmetric face (CFC v0.1 style) or fixed koins with a keying notch (see open questions).

## 4. CubionLink

- **Version:** protocol version 0; document revision v0.2 (2026-12-07). **Status:** draft. "This protocol CAN evolve: it just must stay
  backward compatible."
- **What it defines:** discovery (`HELLO`), routing (per-face tables, TTL 64, seen-packet cache of 64), resource sharing, hot plug
  (`HEARTBEAT` every 100 ms, `GOODBYE`, 500 ms abrupt-disconnect detection), the packet types, the checksum, the timings, the docking
  sequence (π, contact, who are you, energy, catalogue, nexus), transports.
- **Must never break:**
  - every session opens with `HELLO`, whose first 8 bytes are `MAGIC = 0x3141592653589793`;
  - the `HELLO` declares `CFC_VERSION` and `PROTOCOL_VERSION` as **two independent axes**, each negotiated down to the lowest common
    version;
  - the common header `[MAGIC][TYPE][TTL][SRC_UID][DST_UID]` of every other packet;
  - the assigned type codes keep their meaning: `0x02` HEARTBEAT, `0x03` GOODBYE, `0x04` PI, `0x10`-`0x12` RESOURCE_REQ / ACK / NACK,
    `0x20`-`0x22` PWR_REQ / ACK / NACK; `0x80`-`0xFF` stay reserved for experiments;
  - the checksum is CRC-16/CCITT-FALSE (poly 0x1021, init 0xFFFF, no reflection, no final XOR), big-endian;
  - the 128-bit UID identifies, it never authenticates;
  - the docking order: nothing strong is powered before the identity and the energy agreement.
- **Can evolve:** new packet types (additive), new transports, the catalogue format, the security layer (algorithms age, the negotiation
  mechanism stays), timings for faster links.
- **Backward compatibility:**
  - **negotiate down** on each axis (CFC version, protocol version, `PI_DEPTH`);
  - **ignore unknown packet types** (forward compatibility);
  - **reserved bits are sent as 0 and ignored on receipt**;
  - a request with no answer in time is a NACK (`RESOURCE_REQ`: 100 ms; `HELLO`: 200 ms means the face is unconnected);
  - a cube without crypto still joins the mesh, marked unverified;
  - transport independent: the same packets over RS-485 (reference), ESP-NOW, UDP, USB serial, BLE.
- **Known gap:** the `HELLO` is exactly 37 bytes and is told apart from other packets by its length; the 1-byte `PI_DEPTH` saturates at
  255 (year 2255) and "a future protocol version will widen the `HELLO` field". How a wider `HELLO` stays readable by a v0 receiver is not
  specified yet (open).

## 5. π and `PI_DEPTH`

- **Version:** the v0.2 rule (2026-12-07). **Status:** decided.
- **The rule:** `PI_DEPTH = year − 2000` (26 in 2026, 27 from 2027-01-01). The increment happens on January 1st at 00:00 Europe/Zurich
  (2026-12-31T23:00:00Z for 2027), for every cube at the same instant. A cube adds one digit **only if it crosses the New Year powered on
  and time synchronised**; a cube that slept keeps its number, which dates it. Each cube counts with its own clock. A cube with a display
  always shows its depth.
- **Beyond 16 digits:** a `PI` packet (type `0x04`) right after `HELLO` carries the depth (2 bytes, big-endian) and the digits 17 to
  `depth` in ASCII; a wrong digit means no docking.
- **Digits kept:** at least 9,077 (enough until the year 9077); the reference file `pi-9080.txt` has 9,080 digits, the leading 3 included,
  no decimal point.
- **Must never break:** the `MAGIC` value; one digit per year; the common depth is the lowest of the two; π is a recognition and
  link-quality check, **never** a proof of identity.
- **Can evolve:** the width of the depth field in `HELLO` (see the known gap above); continuing π beyond the common depth to measure link
  quality (proposed).
- **Backward compatibility:** a 2027 cube and a 2087 cube still talk; the older one is simply less precise. The v0 draft table
  ("7 → year 1") is superseded; it was one digit per year too.

## 6. The resource table

- **Version:** v0. **Status:** draft.
- **The table** (8 bytes, in `HELLO`): bits 0-3 CPU cores; 4-7 RAM tier; 8-11 storage tier; 12 GPU; 13 display; 14 sensor; 15 power source
  capable; **16-63 reserved, must be 0 in v0, ignored by v0 receivers**.
- **Resource types** (Layer 3, `RESOURCE_REQ`): `0x01` RAM (KB), `0x02` CPU time (% × 10), `0x03` storage (KB), `0x04` GPU (reserved),
  `0xFF` power (mA).
- **Must never break:** the meaning of bits 0-15 and of the assigned resource type codes; resources are **advertised, never assigned**:
  the owning cube accepts or refuses; first valid request wins; a NACK carries what is left.
- **Can evolve:** the reserved bits 16-63; the detailed catalogue of inputs and outputs (name, direction, type and unit, rate, glyph),
  sent as a separate message after the table (docking step 4).
- **Backward compatibility:** a v0 receiver ignores the bits it does not know; the v1 catalogue keeps the 16 bits of v0 unchanged
  (proposed in CubionLink v1).

## 7. Energy negotiation

- **Version:** v0 (CFC v0.1), extended in CubionLink v0.2 docking step 3. **Status:** draft.
- **The rule:** the default is always 5 V. To get 12 V: detect the neighbour on the ID bus (3.3 V, whatever the power state), send
  `PWR_REQ [VOLTAGE] [CURRENT_MA]`, wait for `PWR_ACK` or `PWR_NACK` (50 ms); only after `PWR_ACK` does the source switch. 5 V and
  12 V are never on the same pins at the same time.
- **Extension (v0.2):** per pin group (per koin in the bion standard): each side says what it gives and takes (voltage, current); a group is
  powered only if both agree and the orientation is right (never 24 V on a 3.3 V pin); a resettable fuse per group. The rule: do no harm.
- **Must never break:** 5 V default; nothing above the default without an explicit ACK; a cube that does not know a request answers
  `PWR_NACK` and stays at 5 V.
- **Can evolve:** new voltages, per-group negotiation, current limits.
- **Backward compatibility:** a v0 cube receiving an unknown `PWR_REQ` answers `PWR_NACK`; the requester must accept it.

## 8. The UID

- **Version:** v0.2. **Status:** draft.
- **The rule:** 128 bits, from a read-only ID ROM (DS28E07 or equivalent) at manufacture. A board without an ID ROM builds it from its
  network MAC (6 bytes) and chip identifier (4 bytes), zero padded, last byte = a family code: a weaker identifier, never a credential.
- **Must never break:** a UID identifies, it does not authenticate. Authentication happens higher (challenge-response, a signature at
  docking step 2, the Personal Cubion).
- **Can evolve:** a cryptographic ID chip (for example ATECC608), staying backward compatible: a cube without crypto still joins, unverified.

## 9. CubionLink v1 (proposed)

What the v1 keeps from v0 unchanged: π first, the `HELLO` format, no master, routing, heartbeat, resources advertised, 5 V default, the UID
that identifies but does not authenticate, the two independent version axes.

What it proposes to add:

| layer | what | v1 (proposed) |
|---|---|---|
| physical | the face: the portion (differential DATA+ / DATA−), the ID, the koins | RS-485 half duplex, one bus per face (as v0); the ID on 1-Wire (DS28E07); CAN possible on a bus face |
| transport | what carries the messages | independent: CAN, USB serial, UART, UDP, TCP, BLE, ESP-NOW. "Nothing in between" |
| messages | docking, catalogue, streams, commands | a compact binary format (`postcard`, `no_std`); a readable JSON bridge for debugging (one JSON line per message) |
| security | identity, signature, rights | one key per bion (ed25519 proposed); what a neighbour may command depends on its owner and zone |

A short address given at docking may replace the UIDs on a single bus, for small bions (proposed).

The Rust core (planned): `clp` (the protocol, `no_std`, tested on a PC) and `coeur` (a minimal node), shared by microcontrollers (ESP32-C3,
RP2040, SAMD21), Linux boards, PCs, the browser (WebAssembly) and phones. The reference firmware v0.2 today runs on an ESP8266 over
ESP-NOW (PlatformIO).

Order of work (proposed): `clp` + `coeur` with their tests (π first, then a full docking between two simulated cores, including a koin refused
for a wrong orientation); two processes docking over UDP; the first real `HELLO` between two ESP32; the first bion docking with a Raspberry Pi.

---

## Open questions

These are not decided. Proposals welcome as issues (see below).

1. **Symmetry:** CFC v0.1 wanted a face that works in all 4 rotations, 5 V everywhere by default, 12 V only negotiated. The bion standard
   puts 4 fixed voltages on the 4 koins with a keying notch. Back to symmetry (every voltage negotiated, safer), or fixed koins?
2. **The bus:** RS-485 (the v0 choice: peer to peer, no master; proposed for v1) or CAN?
3. **The key:** a crypto chip per bion (ATECC608), or the proof stays with the Personal Cubion?
4. **The 16 mm bion:** does it speak CubionLink itself, or only through a cubion of 32?
5. **The wide `HELLO`:** how `PI_DEPTH` grows past 255 without breaking v0 receivers.
6. **The plugion:** how data crosses between two sizes.

---

## Maintaining the standard

**The easiest way to work on the standard: find RS-7 at the MakeLab or at the Chill Out** (HEIG-VD, Yverdon-les-Bains). Bring a cube,
a question or a print; the rest of this section is for when you can't.

### What a maintainer protects

Before merging anything, check it against the **Must never break** lists above. The test is simple: take a cube built to the previous
version. Does it still dock, identify itself, get 5 V, and exchange `HELLO` with π? If not, the change is rejected.

### How to propose a change

From [`CONTRIBUTING.md`](CONTRIBUTING.md) and the CFC ratification process:

1. Open an issue with a tag: `[CFC]` for the connector, `[PROTOCOL]` for CubionLink; (proposed) `[SIZE]` for the size rule, `[BION]` for
   the bion standard.
2. Say which standard and which section it touches, and **what an older cube sees**: is the change additive (new type code, reserved bits,
   new optional message) or does it change existing behaviour?
3. Breaking changes are only possible before ratification. After v1.0, extensions are additive only.
4. A change to the wire format comes with a reference implementation and a test (the Rust `clp` crate once it exists: proposed).

### How to version

- **CFC version** and **CubionLink protocol version** are independent bytes in `HELLO`; each is negotiated down. A CFC v2 connector can
  run CubionLink v0, a CFC v1 connector can run CubionLink v3.
- A **document revision** (like v0.2 of CubionLink v0) clarifies or extends without changing what an older cube sees on the wire; it
  keeps the protocol version.
- A change that an older cube would see differently gets a **new protocol version**, used only when both sides announce it (proposed
  wording of the existing "negotiate up if both support it" rule).
- Each spec document states at its top: its version, its status, the date, and "what changed" since the previous revision (as CubionLink
  v0.2 does).

### Ratification (CFC § Ratification process)

1. Community review period: open GitHub issues and discussions.
2. The reference implementation passes the test suite.
3. Three independent cube makers validate interoperability.
4. v1.0 ratified: the spec is frozen, no breaking changes ever.
