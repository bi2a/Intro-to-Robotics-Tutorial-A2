# Task 3 – Bending Machine

Introduction to Robotics – Tutorial · Epson RC+ 7.0 · EasyBuilder Pro

![Full setup](Videos/Full_Setup.jpeg)

## Goal

The user drops a **token** or a **block** into the input box. The robot picks it up, sends it through a sorting box that separates the two shapes, and delivers the matching prize to the star platform.

The whole machine is controlled from an **HMI** (Start, Stop, Pause, Continue, Home, Reset) that also shows the machine status, alarms and the prizes left in each restock box.

## Contents

- [How it works](#how-it-works)
- [Cycle flow](#cycle-flow)
- [Sorting box](#sorting-box)
- [Detection](#detection)
- [Prize station](#prize-station)
- [I/O map](#io-map)
- [HMI interface](#hmi-interface)
- [Error handling](#error-handling)
- [Stop and Pause](#stop-and-pause)
- [Program structure](#program-structure)
- [Taught points](#taught-points)
- [Adjustable parameters](#adjustable-parameters)
- [Known limitations](#known-limitations)
- [Testing](#testing)
- [Files](#files)
- [How to run](#how-to-run)

## How it works

1. **Input:** the user leaves a token or a block in the input box. An inductive proximity sensor detects it.
2. **Transfer:** the Epson robot picks the item with the suction cup and drops it into the sorting box.
3. **Sort:** the item is separated by its shape (see below).
4. **Restock if needed:** if the prize ramp for that item is empty, the robot takes a prize from the restock box and places it on the ramp.
5. **Release:** the pneumatic cylinder for that prize pushes it out.
6. **Deliver:** the robot picks up the prize and leaves it on the star platform for the user.

## Cycle flow

```mermaid
flowchart TD
    A["Wait for item (10 s window, repeats)"] --> B["Pick item and drop it in the sorting box"]
    B --> C{"Which sensor detects the item?"}
    C -- "Block sensor" --> D["Pick block from ramp end and leave it aside"]
    D --> E{"Block sensor still ON?"}
    E -- "Yes" --> F["Alarm 3: wait for Reset"]
    E -- "No" --> G{"Block prize ready?"}
    C -- "Token sensor" --> H{"Token prize ready?"}
    G -- "No" --> I["Restock block ramp"]
    H -- "No" --> J["Restock token ramp"]
    I --> K{"Prize ready now?"}
    J --> L{"Prize ready now?"}
    K -- "No" --> M["Alarm 5: wait for Reset"]
    L -- "No" --> N["Alarm 4: wait for Reset"]
    G -- "Yes" --> O["Fire cylinder and deliver prize"]
    H -- "Yes" --> O
    K -- "Yes" --> O
    L -- "Yes" --> O
    O --> A
    F --> A
    M --> A
    N --> A
```

## Sorting box

The box has two ramps, one above the other.

| Ramp | Path |
|---|---|
| Upper | Rails guide the **block** to the end of the ramp, where it stops in front of its sensor |
| Lower | The **token** falls through a circular hole in the upper ramp and slides down |

Each ramp has an inductive proximity sensor at its end, and each sensor detects its own piece: the block sensor detects the block and the token sensor detects the token.

## Detection

Tokens and blocks pass the sensors too fast for the controller to read them reliably, so the box was designed to make the detection stable:

- The block is **held in front of its sensor** by the end of the upper ramp, so the signal stays ON until the robot removes it.
- After dropping the item, the program waits up to `BOX_WAIT` seconds for the piece to reach its sensor.
- Once the block is detected, the robot picks it from the end of its ramp and leaves it at `Block_Side`. This clears the sensor for the next item.
- If the block sensor is still ON after that, the block was not removed and alarm 3 is raised.

## Prize station

- Two ramps, one for token prizes and one for block prizes.
- Two pneumatic cylinders, one per ramp.
- Two inductive proximity sensors that detect whether a prize is ready on each ramp.
- Two restock boxes with **3 prizes each**, stacked. The robot always takes the top one (6 mm between pieces).

The HMI shows how many prizes are left in each restock box. The count goes down each time the robot takes one, and it is **kept when the controller is turned off** (`Preserve` variables).

## I/O map

| Type | No. | Name in code | Function |
|---|:-:|---|---|
| Input | 18 | `INFEED_PRESENT` | Item in the input box |
| Input | 19 | `TOKEN_BOX` | Token at the end of the lower ramp |
| Input | 20 | `BLOCK_BOX` | Block at the end of the upper ramp |
| Input | 21 | `TOKEN_STOCK` | Token prize ready on its ramp |
| Input | 22 | `BLOCK_STOCK` | Block prize ready on its ramp |
| Output | 8 | `nozzle` | Suction cup |
| Output | 10 | `BLOCK_CILINDER` | Block prize cylinder |
| Output | 11 | `TOKEN_CILINDER` | Token prize cylinder |

Wiring details are in [Documents](Documents).

## HMI interface

The HMI project is in [HMI](HMI). The robot program talks to it through memory I/O.

### Buttons (memory bits)

| Bit | Button | Action |
|:-:|---|---|
| 513 | Start | Starts the cycle (only when idle) |
| 514 | Stop | Stops the robot immediately and returns to the safe position |
| 515 | Pause | Pauses the robot immediately (only while running or waiting for input) |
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
| 4 | Token prize not detected on its ramp after the restock | Same as above |
| 5 | Block prize not detected on its ramp after the restock | Same as above |

### What the operator does

| Situation | Action | Result |
|---|---|---|
| Alarm 1 or 2 | Put new prizes in the restock box, then press **Reset** | Both counters go back to 0 and the robot continues the refill it was doing |
| Alarm 3 | Remove the stuck block, then press **Reset** | The robot goes back to waiting for an item |
| Alarm 4 or 5 | Check the prize ramp and its sensor, remove the piece left in the box, then press **Reset** | The robot goes back to waiting for an item |

After alarms 3–5 are reset, the robot waits for a new item. **No prize is given for the interrupted cycle.**

The Reset button does two things depending on the context: if a fault is active it only clears the fault; otherwise it resets the restock counters. It works on the button press, not while held, so one press never does both.

## Stop and Pause

The work cycle (`Run_Cycle`) runs as its own task (task 3). This lets the HMI act on it right away:

- **Stop** ends the cycle task with `Quit`, closes both cylinders and clears any active fault. `main` then returns the robot to `safe` and sets the status to idle.
- **Pause** freezes the robot and the cycle with `Pause`, even in the middle of a move. **Continue** resumes from the same point with `Cont`.
- The HMI task (task 2) is started with `NoPause`, so the buttons keep working while the robot is paused.

## Program structure

| Function | Role |
|---|---|
| `main` | Motion settings, starts the HMI task, handles Start / Stop / Home |
| `HMI_Task` | Background task: reads buttons and writes status |
| `Run_Cycle` | Waits for an item and runs one sorting cycle at a time |
| `check_Input` | Waits up to 10 s for an item in the input box |
| `take_Input` | Moves the item from the input box to the sorting box |
| `check_Box` | Waits for the sorting sensors and decides the prize path |
| `remove_Block` | Picks the block from the end of its ramp and moves it aside |
| `check_Token_Stock` / `check_Block_Stock` | Checks the prize ramp and fires the cylinder |
| `give_Token_Prize` / `give_Block_Prize` | Delivers the prize to the platform |
| `Token_Re` / `Block_Re` | Refills the prize ramp from the restock box |
| `Restock_Offset` | Pick height in the restock stack (6 mm per piece) |
| `Reset_Restocks` | Sets both restock counters to 0 |
| `Wait_Fault` | Sends the robot to safe and holds the machine until Reset |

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

## Adjustable parameters

| Name | Value | Meaning |
|---|:-:|---|
| `BOX_WAIT` | 3 | Seconds the program waits for the piece to reach its sensor |
| `MAX_RESTOCK` | 3 | Prizes in each restock box |
| `STACK_STEP` | 6 | mm between stacked prizes in the restock box |
| `check_Input(10)` | 10 | Seconds the robot waits for an item before checking again |

### Motion settings

`Power High`, `Speed 50`, `Accel 50, 50`, `SpeedS 100`, `AccelS 500, 500`

## Known limitations

- **Gripper sensors:** they are wired but not read by the program.
- **After Stop:** the suction cup is not released, so a part can stay on the nozzle. The return to `safe` is a point-to-point move from wherever the robot stopped.
- **Pause timing:** a long pause while waiting for an item can delay the next check.

## Testing

| Video | What it shows |
|---|---|
| [Normal cycle – token](Videos/Normal_Cycle_Token.mp4) | Full cycle with a token |
| [Normal cycle – block](Videos/Normal_Cycle_Block.mp4) | Full cycle with a block |
| [Tokens restocked](Videos/Tokens_Restocked.mp4) | The robot refills the token ramp from the restock box |
| [Error handling – token stock empty](Videos/ErrorHandling_TokenStockEmpty.mp4) | Alarm and Reset when the token prizes run out |

More in [Videos](Videos).

## Files

| Resource | Link |
|---|---|
| Full project (ZIP) | [Task3_Final.zip](Task3_Final.zip) |
| HMI project (EBPro) | [HMI](HMI) |
| Wiring documentation | [Documents](Documents) |
| 3D parts (STL and Fusion 360) | [3D Assets](3D%20Assets) |
| Videos and photos | [Videos](Videos) |

## How to run

1. Download and unzip `Task3_Final.zip`.
2. Open `Task3_Final.sprj` in Epson RC+ (*Project → Open*).
3. Build it (*Project → Build*).
4. Check that the taught points and I/O numbers match your cell, and test at low speed first.
5. Load the HMI project (see [HMI](HMI)).
6. Run `main`, then press **Start** on the HMI.

## Authors

- Cristhian Guerreño
- Bianca Garay
- Tamara Id
- Alma Segovia

Course: Introduction to Robotics – NTUST / 2026
