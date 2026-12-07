# The LED cubion 192

![The LED cubion 192](../../images/cubion-led-192.png)

A 192 mm kit cubion that carries a 150 W power supply and 4 light faces, with a 128 cubion on top that drives the LEDs. The power supply lies in its cradle on the bottom face; each light face holds an LED strip in rails behind a 0.8 mm skin.

| | |
|---|---|
| edge | 192 mm (N = 12), with a 128 mm (N = 8) on top |
| corner, edge bar | 22 mm corners, 166 × 8 × 8 mm edges |
| power face | 181.4 × 181.4 × 16 mm with the cradle |
| light faces | 181.4 × 181.4 × 4 mm, 4 of them, one colour each |
| printed volume (all parts) | about 919 cm³ of PLA |

## Parts

| part | qty | size (mm) | PLA per part | in this repo | on the labo |
|---|---|---|---|---|---|
| `cubion-192mm-kit-coin` | 8 | 22 × 22 × 22 | 3.5 cm³ | [STL](../../hardware/models/cubion-192/cubion-192mm-kit-coin.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-192mm-kit-coin.stl) |
| `cubion-192mm-kit-arete` | 12 | 166 × 8 × 8 | 7 cm³ | [STL](../../hardware/models/cubion-192/cubion-192mm-kit-arete.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-192mm-kit-arete.stl) |
| `cubion-192mm-face-alim` | 1 | 181.4 × 181.4 × 16 | 133 cm³ | [STL](../../hardware/models/cubion-192/cubion-192mm-face-alim.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-192mm-face-alim.stl) |
| `cubion-192mm-capot-230` | 1 | 26.1 × 73.1 × 31.9 | 9.8 cm³ | [STL](../../hardware/models/cubion-192/cubion-192mm-capot-230.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-192mm-capot-230.stl) |
| `cubion-192mm-face-ruban` | 4 | 181.4 × 181.4 × 4 | 60.6 cm³ | [STL](../../hardware/models/cubion-192/cubion-192mm-face-ruban.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-192mm-face-ruban.stl) |
| `cubion-plugion-192-128` | 1 | 181.4 × 181.4 × 6 | 132.2 cm³ | [STL](../../hardware/models/cubion-192/cubion-plugion-192-128.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-plugion-192-128.stl) |
| `cubion-128mm-armature-blocs` | 1 | 128 × 128 × 128 | 77.4 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-armature-blocs.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-armature-blocs.stl) |
| `cubion-128mm-face-lampe` | 1 | 117.4 × 117.4 × 4 | 51.3 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-face-lampe.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-face-lampe.stl) |
| `cubion-128mm-connecteurs` | 1 | 118.6 × 118.6 × 3 | 39.7 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-connecteurs.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-connecteurs.stl) |
| `cubion-128mm-face-vissee` | 2 | 118.6 × 118.6 × 3 | 41.1 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-face-vissee.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-face-vissee.stl) |
| `cubion-128mm-boutons` | 1 | 118.6 × 118.6 × 3 | 39.2 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-boutons.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-boutons.stl) |

## Hardware

- a Mean Well LRS-150F-12 power supply (12 V, 150 W)
- a printed 230 V cover screwed over the L, N and earth terminals; the mains cable through a PG7 cable gland
- LED strips, one colour per face
- in the 128 on top: a Raspberry Pi and a MOSFET module (one channel per colour)
- the plugion 192 ↔ 128

## Build

1. Print the light faces in white: the light shines through the 0.8 mm skin.
2. Slide the strips into the rails behind the skin.
3. Mount the power supply in its cradle, screw the 230 V cover on before connecting the mains cable.

## On the labo

- [the print queue](https://labo.j0bot.ch/px/impression)
- [the plugion ploxion](https://labo.j0bot.ch/px/plugion)

## Notes

- Mains voltage. The 230 V cover is not optional: never power the supply with its terminals exposed. Do no harm.
