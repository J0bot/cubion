# Cubion Sizes: the N × 16 mm rule

**Status:** decided. **Version:** 1 (2026-12). **Supersedes:** the 50 × 50 × 50 mm prototype face of CFC v0.1 and of the early vision documents.

---

## 1. The rule

| term | size |
|---|---|
| **bion** | 16 mm: the smallest unit, a cube of 16 × 16 × 16 mm |
| **cubion** | N × 16 mm, **for any N** (N = 1, 2, 3, ...) |

A cubion is sized by the **smallest N × 16 that contains the object and its walls**. There is no preferred N: 48, 64, 80, 96, 128, 160, 192 all
work. The object inside decides.

| N | edge | typical use |
|---|---|---|
| 1 | 16 mm | a bion (the 16 mm test bion, the bions of the bion face) |
| 3 | 48 mm | the small base cubion |
| 4 | 64 mm | an ESP32 or Arduino with a mini breadboard; the bion of 64 (see [`BION-STANDARD.md`](BION-STANDARD.md)) |
| 5 | 80 mm | a battery block |
| 6 | 96 mm | a brick of 4 NVMe drives (6 bions) |
| 8 | 128 mm | a Raspberry Pi 3 or 4 with a 3.5" screen (opening of 112 mm) |
| 12 | 192 mm | a 150 W power supply and LED faces |
| 15 | 240 mm | a 3 × 3 × 3 battery cubion of 80 mm blocks |

Several cubions of the same grid stack into a bigger one: a 3 × 3 × 3 assembly of 80 mm cubions is a 240 mm cubion. A cubion made of
cubions announces itself **as one** from the outside (see CubionLink, the docking sequence): this is the fractal zoom.

![A 240 mm battery cubion made of 27 blocks of 80 mm](../../images/battery-3x3x3-240.png)

## 2. The 16 mm corner (decided, 2026-12-05)

**Every bion and every cubion, whatever its size, has a 16 mm bion corner at each of its 8 corners.** This is the common connector: all sizes
plug corner against corner. Between bions of different sizes, a **plugion** carries the data (see §4).

The earlier 8 mm corner block (`koin-bloc-8`) is to be redrawn at 16 mm.

## 3. Screens: the one exception

A screen cubion takes the size of its module, even off the grid: **the screen is the face**, flush, its edges touching the edges of its
neighbours. Never a screen hidden behind a face with a window.

| screen | cubion edge |
|---|---|
| 3.4" | 70.4 mm |
| 7" | 145 mm |

## 4. Plugions: joining two sizes

A plugion is the plate (and, later, the electronics) that joins two cubions of different sizes: its large side sits in the rebate of the
larger cubion, its small side receives the smaller one. Printed plugions exist for 128 ↔ 64, 128 ↔ 48, 192 ↔ 128 (and the legacy
128 ↔ 100, 100 ↔ 64, 100 ↔ 48). Its role is to carry the data from one bion to another when they differ in size; how it relays CubionLink is not specified yet
(open question).

## 5. Legacy sizes

The catalogue still holds parts made before the rule:

- **50 mm**: the CFC v0.1 prototype face. Superseded, never to be used for new designs.
- **100 mm and 104 mm**: the first chillout cubions (104 mm was chosen so a 3.5" screen fits between the edges). They still print and still
  work; new designs use 96 or 128.

## 6. What must never break

- The **16 mm pitch**. A cubion of 2027 and one of 2127 must sit on the same grid.
- The **16 mm bion corner** at each of the 8 corners of every bion and cubion.
- A cubion's announced size is N × 16 (or the module size for a screen cubion), so a neighbour can compute where it touches.

## 7. What can evolve

- Any N; new screen sizes; the internal structure (armature, kit of corners and edges, PCB faces).
- How faces attach (clips, magnets, screws): see the [Atelier](../atelier/README.md).
- The plugion electronics.
