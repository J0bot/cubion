# Cubion 128: the Raspberry Pi cubion

![Cubion 128: the Raspberry Pi cubion](../../images/cubion-128.png)

The same design at 128 mm: one-piece armature, bottom open, 5 faces that clip into the rebate (the bumps) and hold by their 4 corner magnets. Room for a Raspberry Pi 3 or 4, a 3.5" screen and a half breadboard. Shown exploded.

| | |
|---|---|
| edge | 128 mm (N = 8) |
| opening between edges | 112 mm |
| faces | 118.6 × 118.6 × 3 mm |
| inside | a Raspberry Pi 3 or 4 (the veroboard face has its 4 M2.5 holes, 58 × 49 mm), a 3.5" HDMI screen (window 74 × 49.5 mm, fixings 58 × 49 mm) or a 2.4" screen, a half breadboard (82.5 × 54.5 mm) |
| printed volume (all parts) | about 260 cm³ of PLA |

## Parts

| part | qty | size (mm) | PLA per part | in this repo | on the labo |
|---|---|---|---|---|---|
| `cubion-128mm-armature` | 1 | 128 × 128 × 128 | 79.2 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-armature.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-armature.stl) |
| `cubion-128mm-ecran` | 1 | 118.6 × 118.6 × 3 | 30.1 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-ecran.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-ecran.stl) |
| `cubion-128mm-veroboard` | 1 | 118.6 × 118.6 × 3 | 37.9 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-veroboard.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-veroboard.stl) |
| `cubion-128mm-breadboard` | 1 | 118.6 × 118.6 × 3 | 33.6 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-breadboard.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-breadboard.stl) |
| `cubion-128mm-boutons` | 1 | 118.6 × 118.6 × 3 | 39.2 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-boutons.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-boutons.stl) |
| `cubion-128mm-connecteurs` | 1 | 118.6 × 118.6 × 3 | 39.7 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-connecteurs.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-connecteurs.stl) |

## Hardware

- 20 magnets in the armature, 20 in the faces (square 5 × 5 × 1.5 mm)
- optional screws: M3 × 8 cylinder head, 4 per face, next to each magnet on the diagonal (face hole 3.4 mm, pilot hole 2.5 mm, 6 mm deep, the screw taps into the PLA)
- buttons face: 3 potentiometers (7 mm shaft), 4 buttons of 12 mm, 1 switch of 6 mm
- connectors face: 2 USB-A, 1 USB-C, 1 HDMI, 1 3.5 mm jack, 1 8 mm power jack

## Build

1. PLA, 0.2 mm layers, 3 walls, 15 % infill.
2. Faces flat, without supports; the armature standing, open side down (the 4 top edges bridge; add supports under them only if your printer does not bridge).
3. Magnets: same pole outwards in the whole armature; let each face magnet flip itself onto its partner before gluing.
4. Too tight or too loose a clip: adjust the clearance (0.3 mm) or the bump (0.6 mm) in the parametric model and re-export.

## On the labo

- [the cubion ploxion](https://labo.j0bot.ch/px/cubion-chillout)
- [the print queue](https://labo.j0bot.ch/px/impression)
- [the cubion console](https://labo.j0bot.ch/px/cubion)

## Notes

- Custom faces (buttons of 12 or 16 mm, arcade buttons, potentiometers, encoders, sliders, a joystick, LEDs, a switch, USB-C, a jack, a wire slot) are generated on demand from the cubion ploxion.
