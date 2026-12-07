# The Bion Standard: faces, glyphs and koins

**Status:** v0, partly decided, mostly proposed (2026-12-04 / 2026-12-05). Each rule below is marked **decided** or **(proposed)**.

A **bion** is a component in its own cube: every component is a bion, every face of a bion is a glyph, and the glyph says what passes
through it. This document is the physical face of a bion: where the data goes, where the energy goes, how a human knows what to plug where.

| ![The 64 mm bion: frame and folding faces](../../images/bion-64.png) | ![Top: portion, front: ploxion, right: ion](../../images/bion-glyphs-a.png) | ![A USB bion: the four corner signals](../../images/bion-usb.png) |
|---|---|---|
| the bion of 64 (4 × 16): a frame and 6 faces | the glyph faces: portion, ploxion, ion | a USB bion: −, +, D−, D+ on the corners |

---

## 1. The rule, in one sentence (decided)

**Same glyph against same glyph. The glyph says what passes. The corners (the koins) always carry the energy**, whatever the face.

If the drawings on two faces are not the same, nothing passes (except the energy of the corners, and only after both bions have announced
themselves).

## 2. The connector face

| where | what | status |
|---|---|---|
| **the centre: the portion** (square in square in square) | 3 square rings and a central pad: **GND** (outer ring), **DATA+**, **DATA−** (one differential bus), **ID** (the pad: 1-Wire, the bion says who it is) | decided: portion = data |
| **the 4 koins** (the corners) | the energy: **24 V, 12 V, 5 V, 3.3 V**, one voltage per corner | decided: koins = energy |
| **the keying notch** (in the middle of one edge) | only one way to lay a face on another | (proposed): a koin turned by 90° would put 24 V on 3.3 V |
| **4 magnets** Ø 6 × 3 mm in the middle of the edges (bion of 64) | hold and align | (proposed) |

Concentric square rings touch **whatever the rotation** (0°, 90°, 180°, 270°): data and ground always pass.

The bus on DATA+ / DATA− is RS-485 in CubionLink v0 (the reference choice: peer to peer, no master); CAN remains possible on a bus face
(proposed, see the open questions in [`../SPECS.md`](../SPECS.md)).

## 3. Each face is a glyph

There are 6 glyph faces for the 6 faces of a cube, and koins at the corners of every face. The contacts follow the strokes of the glyph: the
shape of the glyph says how it connects, its symmetry says in which rotations it works.

| glyph | shape | what passes | for a human | rotations | status |
|---|---|---|---|---|---|
| **koin** | nested right triangles, in the corners | the energy (24 · 12 · 5 · 3.3 V, or −, +, D−, D+ for a USB bion), by the 4 long diagonals | "it powers it" | follows the face | decided |
| **portion** | nested squares | the data: the bus of all bions (GND, DATA+, DATA−) and the ID of each | "they talk" | 0°, 90°, 180°, 270° | decided |
| **ploxion** | a rhombus in a rhombus | the ploxion: the app of the bion; one shows, starts or gives its app to the other (screen, programming port) | "it opens the app" | 0°, 90°, 180°, 270° | decided |
| **tsoin** | the hourglass frame with curved sides | the tsoins: what happened; both bions copy and merge their logs (backup, sync) | "it remembers" | 0°, 180° | decided (the tsoin), (proposed) (the backup) |
| **trion** | nested triangles | movement: a driver moves a motor or a servo (3 contacts: signal, +, ground; or 3 phases) | "it moves" | 0°, 120°, 240° | (proposed) |
| **ion** | a triangular spiral, unique to each owner | identity: both bions belong to the same person (the spiral is a physical key) | "it is mine" | one only | (proposed) |
| **wormion** | ovals around a point | what goes through: radio to the outside (antenna), or a rotating joint (arm, turret) | "it goes through, it turns" | any angle | (proposed) |

| ![](../../images/bion-glyphs-a.png) | ![](../../images/bion-glyphs-b.png) |
|---|---|
| top: portion · front: ploxion · right: ion | back: tsoin · left: trion · bottom: wormion |

## 4. The koins: 8 corner blocks, 4 long diagonals = 4 signals (proposed)

- A koin is **one corner block**, shared by the 3 faces that meet there. A bion has 8.
- The two corners at the ends of each **long diagonal** of the cube carry **the same signal** (they are linked through the bion). A cube
  has 4 long diagonals: **4 diagonals = 4 signals**. Then:
  - each face sees the 4 signals, once each;
  - in an assembly of bions, two corners that touch always carry the same signal: the marking depends only on the corner's place in the
    grid (the parity of its coordinates), the same for every bion;
  - in any orientation: turning a cube only permutes its 4 diagonals. The bion finds which is which by measuring.
- **The type of a bion = what its 4 diagonals carry**: USB (−, +, D−, D+), energy (24 · 12 · 5 · 3.3 V; ground goes through the outer
  ring of the portion), antenna (receiver, transmitter), and more to come.
- Since every size has a 16 mm bion corner at each of its 8 corners (see [`SIZES.md`](SIZES.md), decided), the corner block becomes a
  16 mm bion.

## 5. Do no harm (decided principle, proposed mechanism)

- **The koins are off by default.** A bion powers a corner only after the neighbour has announced itself on the portion (ID and
  orientation read), and only if the types go together. A USB bion touching an energy bion would otherwise put 24 V on a data line.
- **Each corner block is isolated by default** (a switch, a MOSFET, between the block and the diagonal) (proposed).
- **A resettable fuse (polyfuse) per koin** (proposed).
- **Two different glyphs never touch electrically**: a trion never meets a portion.
- The ID chip (1-Wire, DS28E07) is powered by its data line, so the base bion reads who is laid on it **before powering a single koin**.
- Male faces (spring pins, pogo) on one side of the cube, female faces (pads) on the other, like a network: +X against −X (proposed).

This is the same order as the CubionLink docking sequence: contact (ID at 3.3 V), who are you, then energy.

## 6. The heart of a bion (proposed, v0 and v1)

| what the bion must do | v0 (available parts) | v1 (soldered on the face) |
|---|---|---|
| know how it is laid | GY-521 (MPU-6050) | LSM6DS3TR-C |
| its memory: 16 GB | a 16 GB microSD | the same, push-push holder, SPI |
| think | an Arduino MKR or an ESP8266 | an ESP32-C3 module (Wi-Fi, Bluetooth, native USB, a CAN controller) |
| talk on the portion | wire | a CAN transceiver (SN65HVD230) on DATA+ / DATA− |
| say who it is | nothing | a 1-Wire chip (DS28E07) on the ID pad |
| power itself | 3.3 V | the 3.3 V koin once the handshake is done |

Estimated parts cost: about 11 CHF per bion at retail, plus the PCB.

## 7. Making faces, from simplest to cleanest

1. **Printed + copper tape**: the printed face has the rings and koins recessed by 0.6 mm; copper tape cut on a vinyl cutter is laid in.
2. **Spring pins (pogo)** in the male faces.
3. **Double-sided PCB faces** (1.6 mm, laid on the printed frame; the folding sizes stay the same).
4. **Rigid-flex PCB** in the cross pattern, for a cube that folds; each rigid panel can carry a small screen.

## 8. The bion of 64 (proposed)

- **A frame of 56** (6 mm bars, printed) that holds the component, and **6 faces of 4 mm** that clip or snap on it.
- **Different sizes so it folds**: top and bottom 64 × 64, front and back 64 × 56, left and right 56 × 56. Unfolded, it is the cross
  pattern; folded, an exact 64 mm cube.

## 9. The 16 mm test bion

Before making dozens of bions, a 16 mm printed test cube checks that cubes laid corner against corner conduct energy and signals: copper tape
folded on each corner (one koin = one block shared by 3 faces), each corner wired to its opposite (the 4 diagonals), 6 magnets Ø 4 × 2 mm with
the poles arranged so that a turned bion repels. The test plan (continuity, contact resistance under 1 A, current, square signal up to 1 MHz,
crosstalk, UART and CAN links, power noise, hot plug, magnets) decides the current per koin and the speed of the portion.

![The 16 mm test bion](../../images/bion-16-test.png)

Files: [`hardware/models/bion-16/`](../../hardware/models/bion-16/).

## 10. What must never break, what can evolve

Nothing here is frozen yet: the bion standard is v0. When it is ratified, the candidates for the frozen part are:

- same glyph against same glyph; the meaning of each **decided** glyph (koin, portion, ploxion, tsoin);
- koins = energy, portion = data, the ID readable before any power;
- koins off by default until both sides have announced themselves.

What can evolve: the meaning of the proposed glyphs, the voltages per koin, the bus on the portion (RS-485 or CAN), the magnets, the
fabrication method, the heart of the bion.

## 11. Open question: symmetry

CFC v0.1 wanted a face that works in all 4 rotations, with 5 V everywhere by default and 12 V only after negotiation. The bion standard v0
puts 4 fixed voltages on the 4 koins and adds a keying notch. Return to symmetry (every voltage goes through negotiation, safer), or keep
fixed koins? **Undecided.** See [`../SPECS.md`](../SPECS.md), open questions.
