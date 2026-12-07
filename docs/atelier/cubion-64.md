# Cubion 64: the base cubion

![Cubion 64: the base cubion](../../images/cubion-64.png)

The smallest everyday cubion: an armature (the 12 edges of a cube, open at the bottom) and 5 faces that clip into its rebate and hold by magnets. A screen on top, a veroboard, a breadboard, buttons and connectors around. Shown exploded.

| | |
|---|---|
| edge | 64 mm (N = 4) |
| opening between edges | 48 mm |
| faces | 54.6 × 54.6 × 3 mm, 5 of them, bottom open |
| inside | an ESP32 or an Arduino, a mini breadboard (47 × 35 mm), a 1.54" screen (window 28 × 28 mm). No Raspberry Pi fits (even a Pi Zero, 65 mm, does not pass 48 mm) |
| printed volume (all parts) | about 75 cm³ of PLA |

## Parts

| part | qty | size (mm) | PLA per part | in this repo | on the labo |
|---|---|---|---|---|---|
| `cubion-64mm-armature` | 1 | 64 × 64 × 64 | 41.6 cm³ | [STL](../../hardware/models/cubion-64/cubion-64mm-armature.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-64mm-armature.stl) |
| `cubion-64mm-ecran` | 1 | 54.6 × 54.6 × 3 | 6 cm³ | [STL](../../hardware/models/cubion-64/cubion-64mm-ecran.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-64mm-ecran.stl) |
| `cubion-64mm-veroboard` | 1 | 54.6 × 54.6 × 3 | 7.7 cm³ | [STL](../../hardware/models/cubion-64/cubion-64mm-veroboard.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-64mm-veroboard.stl) |
| `cubion-64mm-breadboard` | 1 | 54.6 × 54.6 × 3 | 5.4 cm³ | [STL](../../hardware/models/cubion-64/cubion-64mm-breadboard.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-64mm-breadboard.stl) |
| `cubion-64mm-boutons` | 1 | 54.6 × 54.6 × 3 | 7.3 cm³ | [STL](../../hardware/models/cubion-64/cubion-64mm-boutons.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-64mm-boutons.stl) |
| `cubion-64mm-connecteurs` | 1 | 54.6 × 54.6 × 3 | 7.2 cm³ | [STL](../../hardware/models/cubion-64/cubion-64mm-connecteurs.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-64mm-connecteurs.stl) |

## Hardware

- 20 magnets in the armature and 20 in the faces (4 per face corner): square neodymium 5 × 5 × 1.5 mm, glued with cyanoacrylate
- buttons face: 2 potentiometers, 2 push buttons of 12 mm, 1 switch of 6 mm
- connectors face: USB-A, USB-C, HDMI, 3.5 mm jack, 8 mm power jack, a slot for wires
- the electronics: an ESP32 or Arduino board, a small screen, wires

## Build

1. Print the faces flat, without supports.
2. Print the armature standing, the open side on the bed.
3. Glue all armature magnets with the same pole outwards; lay each face magnet on the armature magnet it will meet so it turns itself the right way, mark it, then glue it in the face.
4. Clip each face in: two bumps per edge click into the rebate.

## On the labo

- [the cubion ploxion (manual, faces, sizes)](https://labo.j0bot.ch/px/cubion-chillout)
- [the print queue and every assembly in 3D](https://labo.j0bot.ch/px/impression)
- [the cubion workshop (compose in 16 mm bions)](https://labo.j0bot.ch/px/atelier-cubion)

## Notes

- A 48 mm version (N = 3) exists with the same 5 faces: see the print queue on the labo.
