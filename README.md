# Cubion

> **One standard. Infinite scale. Forever.**

A **cubion** is a cube of N × 16 mm that holds one thing (a computer, a sensor, a battery, a screen, a drawer) and connects to any other
cubion through its faces and corners. When two cubions touch, they open their first message with π, say who they are, agree on energy, and
share what they can do: no cables, no central hub, no configuration. The standard is open (MIT) and built so that **a cube made in 2027
still works with a cube made in 9077**.

---

## Gallery

| | | |
|---|---|---|
| [![Cubion 128, exploded](images/cubion-128.png)](docs/atelier/cubion-128.md) | [![Cubion 64, exploded](images/cubion-64.png)](docs/atelier/cubion-64.md) | [![Cubion 128 kit](images/cubion-128-kit.png)](docs/atelier/cubion-128-kit.md) |
| **Cubion 128**: armature and 5 magnetic faces | **Cubion 64**: the base cubion | **Kit**: 8 corners, 12 edges |
| [![9 bions of 16 mm on a face](images/face-bions.png)](docs/atelier/bion-face.md) | [![A 64 on a 128 through a plugion](images/plugion-128-64.png)](docs/atelier/plugion-128-64.md) | [![The LEGO cubion](images/cubion-lego.png)](docs/atelier/cubion-lego.md) |
| **Bion face**: 9 bions of 16 mm | **Plugion**: two sizes, one stack | **LEGO cubion**: studs and Technic |
| [![The drawer cubion](images/cubion-drawers-128.png)](docs/atelier/cubion-drawers-128.md) | [![The LED cubion 192](images/cubion-led-192.png)](docs/atelier/cubion-led-192.md) | [![Xerbot 1](images/xerbot-1.png)](docs/atelier/xerbot-1.md) |
| **Drawers**: a cubion for storage | **LED 192**: 150 W of light, a 128 on top | **Xerbot 1**: a cubion that balances on two wheels |

| ![The bion of 64](images/bion-64.png) | ![The glyph faces of a bion](images/bion-glyphs-a.png) | ![A 240 mm battery cubion of 27 blocks](images/battery-3x3x3-240.png) |
|---|---|---|
| **Bion standard**: the portion in the centre, koins at the corners | **Glyph faces**: same glyph against same glyph | **The grid**: 27 blocks of 80 make one cubion of 240 |

---

## What it can do (open each one in 3D)

GitHub shows every STL as a 3D model you can turn: click a capability.

| | |
|---|---|
| ◇ **clip on** | two bumps per edge align a face, forty magnets hold it; it comes off by hand. [armature](https://github.com/J0bot/cubion/blob/main/hardware/catalogue/cubion-chillout/cubion-128mm-armature.stl) · [face](https://github.com/J0bot/cubion/blob/main/hardware/catalogue/cubion-chillout/cubion-128mm-face-grille-3-plaque.stl) |
| ✚ **change its face** | buttons, arcade buttons, knobs, encoders, sliders, a joystick, LEDs, USB-C or a jack; the face is generated as an STL. [bion face](https://github.com/J0bot/cubion/blob/main/hardware/catalogue/cubion-chillout/cubion-128mm-face-bions.stl) |
| ◉ **sound** | the speaker cubion: a speaker on one face, a port on another, its response simulated before printing (Thiele/Small). [speaker face](https://github.com/J0bot/cubion/blob/main/hardware/catalogue/cubion-chillout/cubion-128mm-caisson-hp.stl) · [port face](https://github.com/J0bot/cubion/blob/main/hardware/catalogue/cubion-chillout/cubion-128mm-caisson-event.stl) |
| ◎ **roll** | a rolling face and a rolling base: the cubion becomes a small vehicle, driven from a keyboard or a gamepad. [rolling face](https://github.com/J0bot/cubion/blob/main/hardware/catalogue/cubion-chillout/cubion-128mm-face-roulante.stl) |
| ⊞ **snap together** | LEGO studs and Technic holes: prototypes are built with the bricks at hand. [Technic face](https://github.com/J0bot/cubion/blob/main/hardware/catalogue/cubion-chillout/cubion-128mm-face-trous-technic.stl) |
| ⬡ **grow** | any edge from 40 to 600 mm keeps the same 3 × 3 × 3 grid; plugions join cubions of different sizes. [plugion 192 to 128](https://github.com/J0bot/cubion/blob/main/hardware/catalogue/cubion-chillout/cubion-plugion-192-128.stl) · [plugion 128 to 64](https://github.com/J0bot/cubion/blob/main/hardware/catalogue/cubion-chillout/cubion-plugion-128-64.stl) |

Every printable file: [hardware/catalogue/](hardware/catalogue/README.md).

---

## Two doors

### ◇ [Atelier](docs/atelier/README.md): for who builds

Nine printable cubions with renders, dimensions, parts, magnets and screws, the STL files in [`hardware/models/`](hardware/models/),
printing and assembly notes, and their pages on the labo.

### ◈ [Specs](docs/SPECS.md): for engineers

Every protocol and standard with its version and status, **what is frozen and must never break**, what can evolve, the backward
compatibility rules, the open questions, and how to maintain the standard.

---

## The standards at a glance

| standard | version | status | document |
|---|---|---|---|
| Sizes: N × 16 mm, a 16 mm bion corner at every corner | 1 | decided | [`docs/specs/SIZES.md`](docs/specs/SIZES.md) |
| CFC, the Cubion Face Connector | v0.1 | draft (50 mm face superseded by the size rule) | [`hardware/connector-spec/CFC-v0.1.md`](hardware/connector-spec/CFC-v0.1.md) |
| The bion standard: faces, glyphs, koins | v0 | partly decided, mostly proposed | [`docs/specs/BION-STANDARD.md`](docs/specs/BION-STANDARD.md) |
| CubionLink, the protocol | protocol 0, revision v0.2 (2026-12-07) | draft | [`software/protocol/CubionLink-v0.md`](software/protocol/CubionLink-v0.md) |
| π and `PI_DEPTH` (one digit per year) | v0.2 rule | decided | [CubionLink § Magic number](software/protocol/CubionLink-v0.md#magic-number-π), [`pi-9080.txt`](software/protocol/pi-9080.txt) |
| Resource table, energy negotiation, UID | v0 | draft | [`docs/SPECS.md`](docs/SPECS.md) |
| CubionLink v1 (layers, Rust core) | v1 | proposed | [`docs/SPECS.md` § 9](docs/SPECS.md#9-cubionlink-v1-proposed) |

Nothing is frozen yet: the connector is frozen at its v1.0 ratification. Until then, everything is open for discussion, and every change
already has to respect the backward compatibility rules.

Every CubionLink session opens with a `HELLO` packet whose magic number is π:

```
MAGIC = 0x3141592653589793
```

and one more digit of π is verified each year: `PI_DEPTH = year − 2000`. A cube keeps its count only if it crossed the New Year powered
on; a cube that slept keeps its old number, which dates it.

---

## Core principles

1. **Eternal backward compatibility.** A cube from 2027 works with a cube from 2127. Negotiate down, ignore what you do not know, keep
   reserved bits at zero.
2. **Open source forever.** MIT. Anyone can build cubes, anyone can sell cubes, the standard stays free.
3. **Physical = logical.** Two cubes that touch are connected. Plug, it works.
4. **No main cube.** Every cube is complete on its own and better with others.
5. **Distributed energy.** One plug on any cube can feed the mesh; nothing above the default voltage without both sides agreeing.
6. **Security as a foundation.** A UID identifies, it never authenticates; the proof comes from keys. Algorithms age, the negotiation
   mechanism stays.
7. **Do no harm.** Corners stay off until both cubes have announced themselves.

More in [`docs/PHILOSOPHY.md`](docs/PHILOSOPHY.md) and [`docs/VISION.md`](docs/VISION.md).

---

## Repository

```
cubion/
├── README.md
├── LICENSE                     MIT
├── docs/
│   ├── SPECS.md                index of every standard: frozen, evolving, compatibility, maintenance
│   ├── specs/
│   │   ├── SIZES.md            the N × 16 mm rule
│   │   └── BION-STANDARD.md    faces, glyphs, koins
│   ├── atelier/                nine example cubions, how to build and print
│   ├── VISION.md               the long-term ecosystem
│   ├── PHILOSOPHY.md           moral commitments
│   ├── TEAM.md                 roles, how to join
│   └── CONTRIBUTING.md         contribution rules
├── hardware/
│   ├── connector-spec/         CFC, the Cubion Face Connector
│   └── models/                 STL files: cubion-64, cubion-128, cubion-192, bion-16, xerbot
├── software/
│   └── protocol/               CubionLink and the reference digits of π
└── images/                     renders used by the docs
```

## Live on the labo

The cubions are designed and printed at the labo: [labo.j0bot.ch/cubion](https://labo.j0bot.ch/cubion) (the project page),
[the print queue with every assembly in 3D](https://labo.j0bot.ch/px/impression),
[the cubion workshop](https://labo.j0bot.ch/px/atelier-cubion),
[the cubion ploxion](https://labo.j0bot.ch/px/cubion-chillout),
[the CubionLink ploxion](https://labo.j0bot.ch/px/cubionlink).

## Contributing

The standard is open for discussion before v1.0 ratification; after v1.0 the connector is frozen and extensions are additive only. Read
[`docs/SPECS.md`](docs/SPECS.md#maintaining-the-standard), then [`docs/CONTRIBUTING.md`](docs/CONTRIBUTING.md). To join, see
[`docs/TEAM.md`](docs/TEAM.md).

## License

[MIT](LICENSE), because the goal is maximum spread. Companies can build and sell proprietary cubes; the standard stays open, so their
cubes must work with everyone else's.

---

*Cubion is the physical layer of the [Xerboxion](https://github.com/j0bot) ecosystem: each cube is a node, CubionLink is the layer between
cubes.*
