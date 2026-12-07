# Atelier: build a cubion

The workshop side of Cubion: printable cubions with their renders, dimensions, parts and hardware, the files in this repository, and their
pages on the labo ([labo.j0bot.ch](https://labo.j0bot.ch/cubion)). For the rules every cube must follow, see the [Specs](../SPECS.md).

## The examples

| | | |
|---|---|---|
| [![](../../images/cubion-64.png)](cubion-64.md) | [![](../../images/cubion-128.png)](cubion-128.md) | [![](../../images/cubion-128-kit.png)](cubion-128-kit.md) |
| [**Cubion 64**](cubion-64.md): the base cubion, ESP32 or Arduino | [**Cubion 128**](cubion-128.md): the Raspberry Pi cubion | [**Cubion 128 kit**](cubion-128-kit.md): 8 corners, 12 edges |
| [![](../../images/face-bions.png)](bion-face.md) | [![](../../images/plugion-128-64.png)](plugion-128-64.md) | [![](../../images/cubion-lego.png)](cubion-lego.md) |
| [**The bion face**](bion-face.md): 9 bions of 16 mm | [**Plugion 128 ↔ 64**](plugion-128-64.md): two sizes, one stack | [**The LEGO cubion**](cubion-lego.md): studs and Technic |
| [![](../../images/cubion-drawers-128.png)](cubion-drawers-128.md) | [![](../../images/cubion-led-192.png)](cubion-led-192.md) | [![](../../images/xerbot-1.png)](xerbot-1.md) |
| [**The drawer cubion**](cubion-drawers-128.md): storage | [**The LED cubion 192**](cubion-led-192.md): 150 W of light | [**Xerbot 1**](xerbot-1.md): the balancing cubion |

| example | edge | N | printed volume | key hardware |
|---|---|---|---|---|
| [Cubion 64](cubion-64.md) | 64 mm | 4 | ~75 cm³ | 40 square magnets 5 × 5 × 1.5 |
| [Cubion 128](cubion-128.md) | 128 mm | 8 | ~260 cm³ | 40 square magnets, optional M3 × 8 screws |
| [Cubion 128 kit](cubion-128-kit.md) | 128 mm | 8 | ~76 cm³ (armature) | none for the armature |
| [The bion face](bion-face.md) | 128 / 16 mm | 8 / 1 | ~86 cm³ | square magnets |
| [Plugion 128 ↔ 64](plugion-128-64.md) | 128 + 64 mm | 8 + 4 | ~367 cm³ | magnets of both cubions |
| [The LEGO cubion](cubion-lego.md) | 128 mm | 8 | ~333 cm³ | magnet blocks 8 × 5 × 3, an SG90 |
| [The drawer cubion](cubion-drawers-128.md) | 128 mm | 8 | ~524 cm³ | springs, square magnets |
| [The LED cubion 192](cubion-led-192.md) | 192 + 128 mm | 12 + 8 | ~919 cm³ | 12 V 150 W supply, LED strips, Pi, MOSFETs |
| [Xerbot 1](xerbot-1.md) | 128 mm | 8 | ~373 cm³ | Pi Zero 2 W, TB6612, MPU-6050, 2 ToF, 4 × 18650 |

Volumes come from the labo print catalogue ([`impressions.json`](https://labo.j0bot.ch/objets/impressions.json)); renders are OpenSCAD
previews of the same STL files, placed as in the catalogue's assemblies.

---

## How a cubion is built

A cubion is an **armature** (the 12 edges of a cube) and **faces** that close it.

- **Size:** N × 16 mm, the smallest N that holds what goes inside ([the size rule](../specs/SIZES.md)). Common sizes: 48, 64, 128, 192.
- **The armature:** in one piece (one print, the bottom open), or as a **kit** of 8 corners and 12 edges (prints flat, travels in a bag).
- **The faces:** plates of 3 mm (4 to 8 mm for special faces) in a 3 mm rebate. Each face has two small bumps per edge that click into
  hollows in the rebate.
- **Magnets:** 4 per face, at the corners, and 4 matching ones in the armature: 20 + 20 for a cubion with 5 faces. Square neodymium
  5 × 5 × 1.5 mm in the faces; in the armature, the same squares or 8 × 5 × 3 mm blocks (the "blocs" armature).
- **Screws (optional):** an M3 × 8 cylinder-head screw at each corner, next to the magnet. Face hole 3.4 mm; pilot hole 2.5 mm, 6 mm deep:
  the screw taps itself into the PLA. A face can be magnetic, screwed, or both. An armature printed without pilot holes can be drilled
  through the face holes.

### Printing

- PLA, 0.2 mm layers, 3 walls, 15 % infill.
- **Faces:** flat, no supports.
- **Armature:** standing, the open side on the bed. The 4 top edges bridge; if your printer does not bridge them, add supports under those
  4 edges only.
- **Kit pieces:** flat, no supports.

### Magnets, the right way round

1. Glue **every armature magnet with the same pole outwards** (mark that pole on the packet).
2. For each face magnet: lay it on the armature magnet it will meet; it flips itself the right way. Mark its top, then glue it into the face.
3. Glue: a drop of cyanoacrylate at the bottom of the pocket. Or melt the PLA rim over a corner of the magnet with a soldering iron,
   **never touching the magnet**: neodymium loses its strength for good above about 80 °C.

### Safety

- Mains voltage (the LED cubion's 230 V supply): always under its printed cover, cable through a gland.
- Lithium cells (the xerbot's 18650s): use a holder and a protection board.
- The bion standard's koins stay off until both bions have announced themselves. Do no harm.

---

## On the labo

| page | what |
|---|---|
| [labo.j0bot.ch/cubion](https://labo.j0bot.ch/cubion) | the public project page of the cubion |
| [labo.j0bot.ch/px/cubion-chillout](https://labo.j0bot.ch/px/cubion-chillout) | the cubion ploxion: the manual, every size, custom faces |
| [labo.j0bot.ch/px/impression](https://labo.j0bot.ch/px/impression) | the print queue: every part and every assembly in 3D, exploded |
| [labo.j0bot.ch/px/atelier-cubion](https://labo.j0bot.ch/px/atelier-cubion) | the cubion workshop: compose a cubion in 16 mm bions |
| [labo.j0bot.ch/px/cubions](https://labo.j0bot.ch/px/cubions) | the cubion objects in 3D |
| [labo.j0bot.ch/px/plugion](https://labo.j0bot.ch/px/plugion) | plugions: joining sizes |
| [labo.j0bot.ch/px/xerbot](https://labo.j0bot.ch/px/xerbot) | xerbots: cubions that move |
| [labo.j0bot.ch/px/cubionlink](https://labo.j0bot.ch/px/cubionlink) | the CubionLink ploxion |

## Submit your cubion

See [`CONTRIBUTING.md`](../CONTRIBUTING.md#how-to-submit-a-cube-design): fork, add your cubion (files, parts list, photos), open a pull
request. Give its size as N × 16 mm.
