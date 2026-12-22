# Task 3 – Sorting Prize Machine

Introduction to Robotics – Tutorial · Epson RC+

## Goal

The user drops a **token** or a **block** into the input box. The robot picks it up, sends it through a sorting box that separates the two shapes, and delivers the matching prize to the star platform.

## How it works

1. **Input:** the user leaves a token or a block in the input box. An inductive proximity sensor detects it.
2. **Transfer:** the Epson robot picks the item with the suction cup and drops it into the sorting box.
3. **Sort:** the item is separated by its shape (see below).
4. **Restock if needed:** if the prize ramp for that item is empty, the robot takes a prize from the restock box and places it on the ramp.
5. **Release:** the pneumatic cylinder for that prize pushes it out.
6. **Deliver:** the robot picks up the prize and leaves it on the star platform for the user.

## Sorting box

The box has two ramps, one above the other.

| Ramp | Path |
|---|---|
| Upper | Rails guide the **block** to the end of the ramp |
| Lower | The **token** falls through a circular hole in the upper ramp and slides down |

Each ramp has an inductive proximity sensor at its end. The current program reads only the block sensor: if no block is detected within about 3 s, the item is treated as a token.

## Prize station

- Two ramps, one for token prizes and one for block prizes.
- Two pneumatic cylinders, one per ramp.
- Two inductive proximity sensors that detect whether a prize is ready on each ramp.
- Two restock boxes with **3 prizes each**.

The HMI shows how many prizes are left in each restock box. The count goes down each time the robot takes one.

## I/O map

| Type | No. | Name in code | Function |
|---|:-:|---|---|
| Input | 18 | `INFEED_PRESENT` | Item in the input box |
| Input | 19 | `TOKEN_BOX` | Token at the end of the lower ramp (defined, not read yet) |
| Input | 20 | `BLOCK_BOX` | Block at the end of the upper ramp |
| Input | 21 | `TOKEN_STOCK` | Token prize ready on its ramp |
| Input | 22 | `BLOCK_STOCK` | Block prize ready on its ramp |
| Output | 8 | `nozzle` | Suction cup |
| Output | 10 | `BLOCK_CILINDER` | Block prize cylinder |
| Output | 11 | `TOKEN_CILINDER` | Token prize cylinder |

## HMI interface

### Buttons (memory bits)

| Bit | Button | Action |
|:-:|---|---|
| 513 | Start | Starts the cycle (only when idle) |
| 514 | Stop | Ends the cycle and returns to the safe position |
| 515 | Pause | Pauses the robot |
| 516 | Continue | Resumes after a pause |
| 517 | Home | Moves to the safe position (only when idle) |
| 518 | Reset | Clears a fault; with no active fault, resets both restock counters |

### Status (output words)

| Word | Content |
|:-:|---|
| 32 | Machine status |
| 33 | Alarm code |
| 34 | Token prizes left in the restock box |
| 35 | Block prizes left in the restock box |

| Status | Meaning |
|:-:|---|
| 0 | Idle |
| 1 | Running |
| 2 | Paused |
| 3 | Call manager |
| 4 | Waiting for input |

## Error handling

| Alarm | Cause | What happens |
|:-:|---|---|
| 1 | Token restock box empty | The alarm shows when the last prize is taken. The robot stops at the next token refill until Reset is pressed |
| 2 | Block restock box empty | Same as above, for blocks |
| 3 | Block still detected after removal (stuck) | Robot goes to safe, shows *Call manager* and waits for Reset |
| 4 | Token prize not detected on its ramp | Same as above |
| 5 | Block prize not detected on its ramp | Same as above |

After alarms 3–5 are reset, the robot waits for a new item. No prize is given for the interrupted cycle.

## Program structure

| Function | Role |
|---|---|
| `main` | Motion settings, starts the HMI task, handles Start / Stop / Home |
| `HMI_Task` | Background task: reads buttons and writes status |
| `Run_Cycle` | Waits for an item and runs one sorting cycle at a time |
| `take_Input` | Moves the item from the input box to the sorting box |
| `check_Box` | Decides between block and token |
| `remove_Block` | Picks the block from the end of its ramp and moves it aside |
| `check_Token_Stock` / `check_Block_Stock` | Checks the prize ramp and fires the cylinder |
| `give_Token_Prize` / `give_Block_Prize` | Delivers the prize to the platform |
| `Token_Re` / `Block_Re` | Refills the prize ramp from the restock box |
| `Restock_Offset` | Pick height in the restock stack (6 mm per piece) |
| `Wait_Fault` | Holds the machine until Reset |

## Taught points

| # | Label | Description |
|:-:|---|---|
| 0 | `Box_Point` | Drop point into the sorting box |
| 1 | `Infeed` | Item pick position in the input box |
| 2 | `BLOCK_PRIZE_RESTOCK` | Refill position on the block prize ramp |
| 3 | `TOKEN_PRIZE_RESTOCK` | Refill position on the token prize ramp |
| 4 | `BLOCK_RESTOCK` | Block restock box |
| 5 | `TOKEN_RESTOCK` | Token restock box |
| 6 | `Prize` | Star platform |
| 7 | `TOKEN_PRIZE` | Token prize pick position |
| 8 | `BLOCK_PRIZE` | Block prize pick position |
| 9 | `safe` | Safe position |
| 10 | `Grab_Block` | Block pick position at the end of the upper ramp |
| 11 | `Block_Side` | Where the sorted block is left |

## Motion settings

`Power High`, `Speed 50`, `Accel 50, 50`, `SpeedS 100`, `AccelS 500, 500`

## Files

| Resource | Link |
|---|---|
| Project source | [Task3_Final](Task3_Final) |
| Main program | [Main.prg](Task3_Final/Main.prg) |
| Full project (ZIP) | [Task3_Final.zip](Task3_Final.zip) |
| 3D-printed parts | [3D Assets](3D%20Assets) |

## How to run

1. Download and unzip `Task3_Final.zip`.
2. Open `Task3_Final.sprj` in Epson RC+ (*Project → Open*).
3. Build it (*Project → Build*).
4. Check that the taught points and I/O numbers match your cell, and test at low speed first.
5. Run `main`, then press **Start** on the HMI.

## Known limitations

- The token sensor is not read, so a stuck token is not detected.
- A block that jams before reaching its sensor is treated as a token.

## Authors

- Cristhian Guerreño
- Bianca Garay
- Tamara Id
- Alma Segovia

Course: Introduction to Robotics – NTUST / 2026
