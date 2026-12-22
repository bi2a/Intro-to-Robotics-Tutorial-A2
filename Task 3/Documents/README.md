# Task 3 – Documents

Electrical documentation for the sorting prize machine.

## Wiring diagram

![Wiring Diagram]<img width="1300" height="760" alt="WhatsApp Image 2026-12-10 at 14 19 26" src="https://github.com/user-attachments/assets/8ed92685-397f-447c-89ef-70cd1ca895ed" />


Editable source: [Circuit Diagram](Documents/circuit.cddx.zip) (Circuit Diagram)

## Power supply

The system uses an external **24 V** power supply.

| Connection | Goes to |
|---|---|
| +V | Sensor VCC, solenoids, gripper sensors and input common 16–23 (pin 34) |
| -V | Input common 8–15 (pin 18) and output common 8–15 (pin 33) |
| GND | Sensor GND |

## Inductive proximity sensors

| Sensor | Robot pin | Input | Name in code |
|---|:-:|:-:|---|
| Infeed | 37 | 18 | `INFEED_PRESENT` |
| Token | 38 | 19 | `TOKEN_BOX` |
| Block | 39 | 20 | `BLOCK_BOX` |
| Token prize | 40 | 21 | `TOKEN_STOCK` |
| Block prize | 41 | 22 | `BLOCK_STOCK` |

## Gripper sensors

| Sensor | Robot pin | Input |
|---|:-:|:-:|
| X 1 | 19 | 8 |
| X 2 | 20 | 9 |
| Y 1 | 23 | 12 |
| Y 2 | 24 | 13 |

The current program does not read these inputs.

## Solenoids

| Solenoid | Robot pin | Output |
|---|:-:|:-:|
| 1 | 29 | 8 |
| 2 | 30 | 9 |
| 4 | 43 | 11 |

