# Task 3 – Documents

Electrical documentation for the bending machine.

## Wiring diagram

<img width="1300" height="760" alt="Wiring diagram" src="https://github.com/user-attachments/assets/8ed92685-397f-447c-89ef-70cd1ca895ed" />

Editable source: [Circuit Diagram](circuit.cddx.zip) (Circuit Diagram Web format, `.cddx`).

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
| Token | 38 | 19 | `TOKEN_BOX` (not read by the program) |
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

| Solenoid | Robot pin | Output | Name in code | Function |
|---|:-:|:-:|---|---|
| 1 | 29 | 8 | `nozzle` | Suction cup |
| 2 | 30 | 9 | `[CHECK]` | `[CHECK: not used by the program]` |
| 4 | 43 | 11 | `TOKEN_CILINDER` | Token prize cylinder |
| `[CHECK]` | `[CHECK]` | 10 | `BLOCK_CILINDER` | Block prize cylinder |

`[CHECK]`: the code uses outputs 8, 10 and 11, but the previous version of this table listed 8, 9 and 11. Confirm the real wiring of the block cylinder (output 10) and update the diagram if needed.

## Full I/O used by the program

| Type | No. | Name in code |
|---|:-:|---|
| Input | 18 | `INFEED_PRESENT` |
| Input | 19 | `TOKEN_BOX` (defined, not read) |
| Input | 20 | `BLOCK_BOX` |
| Input | 21 | `TOKEN_STOCK` |
| Input | 22 | `BLOCK_STOCK` |
| Output | 8 | `nozzle` |
| Output | 10 | `BLOCK_CILINDER` |
| Output | 11 | `TOKEN_CILINDER` |
| Memory bits | 513–518 | HMI buttons (Start, Stop, Pause, Continue, Home, Reset) |
| Output words | 32–35 | Status, alarm code, token restocks left, block restocks left |

## Related

- Robot program and alarm logic: [Task 3 README](../README.md)
