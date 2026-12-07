# Xerbot 1: the balancing cubion

![Xerbot 1: the balancing cubion](../../images/xerbot-1.png)

A 128 cubion on two wheels, without a caster: it stands and balances on its own (a self-balancing robot), stands back up, and avoids obstacles with its two time-of-flight sensors. Inside, a tilted OLED screen and the gyroscope sit on printed supports.

| | |
|---|---|
| edge | 128 mm (N = 8) |
| chassis | 120 × 80 × 31 mm |
| wheels | Ø 60 × 12 mm, 2 of them |
| faces | screen on top, 3 screwed faces, connectors |
| printed volume (all parts) | about 373 cm³ of PLA |

## Parts

| part | qty | size (mm) | PLA per part | in this repo | on the labo |
|---|---|---|---|---|---|
| `cubion-128mm-armature` | 1 | 128 × 128 × 128 | 79.2 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-armature.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-armature.stl) |
| `cubion-128mm-ecran` | 1 | 118.6 × 118.6 × 3 | 30.1 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-ecran.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-ecran.stl) |
| `cubion-128mm-face-vissee` | 3 | 118.6 × 118.6 × 3 | 41.1 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-face-vissee.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-face-vissee.stl) |
| `cubion-128mm-connecteurs` | 1 | 118.6 × 118.6 × 3 | 39.7 cm³ | [STL](../../hardware/models/cubion-128/cubion-128mm-connecteurs.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-128mm-connecteurs.stl) |
| `chassis` | 1 | 120 × 80 × 31 | 58.1 cm³ | [STL](../../hardware/models/xerbot/xerbot-chassis.stl) | [STL](https://labo.j0bot.ch/objets/chassis.stl) |
| `wheel` | 2 | 60 × 60 × 12 | 15.5 cm³ | [STL](../../hardware/models/xerbot/xerbot-wheel.stl) | [STL](https://labo.j0bot.ch/objets/wheel.stl) |
| `cubion-support-oled-incline` | 1 | 44 × 25.1 × 39.6 | 9.8 cm³ | [STL](../../hardware/models/xerbot/cubion-support-oled-incline.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-support-oled-incline.stl) |
| `cubion-support-gy521` | 1 | 36 × 12 × 23 | 2.2 cm³ | [STL](../../hardware/models/xerbot/cubion-support-gy521.stl) | [STL](https://labo.j0bot.ch/objets/cubion-chillout/cubion-support-gy521.stl) |

## Hardware

- a Raspberry Pi Zero 2 W
- a TB6612 motor driver and the two wheel motors
- a GY-521 (MPU-6050) gyroscope
- 2 time-of-flight distance sensors
- a 1.3" I²C OLED
- an I²C multiplexer
- 4 × 18650 cells
- M3 × 8 screws for the screwed faces

## On the labo

- [the xerbot ploxion](https://labo.j0bot.ch/px/xerbot)
- [the print queue](https://labo.j0bot.ch/px/impression)
- [the spiderbot: 8 SG90 legs under a cubion](https://labo.j0bot.ch/px/spiderbot)
