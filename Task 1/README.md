# Task 1 – Pick and Place

Introduction to Robotics – Tutorial · Epson RC+

| Real robot | RC+ simulator (14/12) |
|:---:|:---:|
| <img src="media/task1_real.gif" width="260"> | <img src="media/task1_sim.gif" width="400"> |

## Goal

Move 3 tokens and 3 blocks from the stacks in the infeed to their own pockets in the tray. Every part goes through the alignment station first, so it is centered on the nozzle before it is placed.

## How it works

For each part, the robot runs the same cycle:

1. **Pick** the part from the top of its stack in the infeed (tokens and blocks have separate stacks).
2. **Align**: move to the alignment station, release the part so it settles, and pick it up again centered on the nozzle.
3. **Place** the part in its assigned pocket in the tray.
4. **Repeat** until the 3 tokens and 3 blocks are in their pockets.

Since each stack gets shorter after every pick, the pick height is adjusted on each iteration. Between steps the robot returns to the safe position (`Retract_Safe`) to avoid collisions with the fixtures.

## Base program and our changes

The base program was given by the course. We imported it into Epson RC+ and adapted it to our own cell, mainly by **teaching the 7 points on our fixtures**.

### Taught points

Each fixture has its own local coordinate system, so the points are stored relative to it. If a fixture is moved, only its local frame needs to be re-taught.

| # | Label | Local | Description |
|:-:|---|:-:|---|
| 1 | `Infeed_Token` | 1 | Pick position at the top of the token stack in the infeed |
| 2 | `Infeed_Block` | 1 | Pick position at the top of the block stack in the infeed |
| 3 | `Align_Token` | 2 | Token placement on the alignment station |
| 4 | `Align_Block` | 2 | Block placement on the alignment station |
| 5 | `Tray_Block` | 3 | Block pocket in the tray |
| 6 | `Tray_Token` | 3 | Token pocket in the tray |
| 7 | `Retract_Safe` | 0 | Safe position away from the fixtures (robot base frame) |

All points use the same arm configuration: `Righty`, `Above`, `NoFlip`.

The tray points use a different `U` angle than the rest (-56.9° and -19.5° instead of 30.5°), so that each part is rotated to fit its pocket.

### Robot setup

Motion parameters are set once in the `Robot_Setup` function:

```vb
Function Robot_Setup
    Motor On
    Power High
    Speed 100
    Accel 100, 100
    SpeedS 1500
    AccelS 10000
    Tool 1
Fend
```

| Parameter | Value | Meaning |
|---|---|---|
| `Power High` | – | High power mode enabled |
| `Speed` / `Accel` | 100 / 100, 100 | Point-to-point (PTP) motion at full speed and acceleration |
| `SpeedS` / `AccelS` | 1500 / 10000 | Speed and acceleration for straight-line (CP) motion |
| `Tool 1` | – | Tool definition for the nozzle |

Other changes: [tool delays, offsets, etc.]

## Files

| Resource | Link |
|---|---|
| 📁 Full project (ZIP) | [task1_project.zip](link) |
| 📄 Main program | [Main.prg](link) |
| 📍 Points file | [points.pts](link) |
| 🎥 Real robot video | [task1_real.mp4](link) |
| 🖥️ Simulation video | [task1_sim.mp4](link) |

## How to run

1. Download and unzip `task1_project.zip`.
2. Open the project in Epson RC+ (*Project → Open*).
3. Build it (*Project → Build*).
4. **Simulator:** open the Simulator window and run `main`.
5. **Real robot:** check that the taught points match your cell and run at low speed first.

## Results

- Parts moved: 3 tokens + 3 blocks
- Cycle time: [XX s]
- Failed attempts: [none / describe]

## Challenges and solutions

- [E.g. alignment station: part not centered → adjusted wait time]
- [E.g. stack height changing after each pick → height offset per iteration]

## Authors

- [Name 1]
- [Name 2]

Course: Introduction to Robotics – [University / Year]
