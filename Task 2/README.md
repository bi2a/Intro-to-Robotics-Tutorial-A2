# Task 2 – Stacking

Introduction to Robotics – Tutorial · Epson RC+

## Goal

Stack **20 parts**: 10 tokens and 10 blocks. The parts come from two feeders, with **5 tokens and 5 blocks per feeder**.

## How it works

The robot takes the parts from each feeder and builds a single stack at the final position (`Final`):

1. **Pick** a part (token or block) from feeder 1 or feeder 2.
2. **Move** to the stacking position.
3. **Place** the part on top of the stack. The place height increases with every part, since the stack gets taller.
4. **Repeat** until all 20 parts are stacked (5 tokens + 5 blocks from feeder 1, and 5 tokens + 5 blocks from feeder 2).

Stacking order: [e.g. alternating token / block, or all of feeder 1 first and then feeder 2].

## Base program and our changes

The base program was given by the course. We imported it into Epson RC+ and adapted it to our own cell, mainly by **teaching the points on our fixtures**.

### Taught points

Each feeder has its own local coordinate system, so the pick points are stored relative to it. If a feeder is moved, only its local frame needs to be re-taught.

| # | Label | Local | Description |
|:-:|---|:-:|---|
| 0 | `Final` | 0 | Stacking position where the 20 parts are piled up (robot base frame) |
| 1 | `Block1_Point` | 1 | Block pick position at feeder 1 |
| 2 | `Token1_Point` | 1 | Token pick position at feeder 1 |
| 3 | `Block2_Point` | 2 | Block pick position at feeder 2 |
| 4 | `Token2_Point` | 2 | Token pick position at feeder 2 |

All points use the same arm configuration: `Righty`, `Above`, `NoFlip`.

Points are stored in `robot1.pts`.

### Robot setup

Motion parameters are set once in the `Robot_Setup` function:

```vb
Function Robot_Setup
    Motor On
    Power High
    Speed 100
    Accel 100, 100
    SpeedS 500
    AccelS 5000
    Tool 1
Fend
```

| Parameter | Value | Meaning |
|---|---|---|
| `Power High` | – | High power mode enabled |
| `Speed` / `Accel` | 100 / 100, 100 | Point-to-point (PTP) motion at full speed and acceleration |
| `SpeedS` / `AccelS` | 500 / 5000 | Speed and acceleration for straight-line (CP) motion, lower than in Task 1 for a more careful stacking |
| `Tool 1` | – | Tool definition for the nozzle |

Other changes: [tool delays, offsets, stack height increment, etc.]

## Files

| Resource | Link |
|---|---|
| 📁 Full project (ZIP) | [Stacking_GroupA2.zip](Stacking_GroupA2.zip) |
| 🧩 HMI project | [HMI_task1_2.emtp](HMI_task1_2.emtp) |
| 🎥 Real robot video | [Watch on YouTube](https://youtu.be/PEGAR_LINK_VIDEO) |
| 🖥️ Simulation video | [Watch on YouTube](https://youtu.be/PEGAR_LINK_SIMULACION) |
| ⬇️ Real robot video (MP4 file) | [Stacking_Video_GroupA2.mp4](Stacking_Video_GroupA2.mp4) |

## How to run

1. Download and unzip `Stacking_GroupA2.zip`.
2. Open the project in Epson RC+ (*Project → Open*).
3. Build it (*Project → Build*).
4. **Simulator:** open the Simulator window and run `main`.
5. **Real robot:** check that the taught points match your cell and run at low speed first.

## Results

- Parts stacked: 20 (10 tokens + 10 blocks)
- Cycle time: [XX s]
- Failed attempts: [none / describe]

## Challenges and solutions

- [E.g. stack stability: parts falling → lower SpeedS and AccelS]
- [E.g. stack height growing → height offset per part]

## Authors

- [Name 1]
- [Name 2]

Course: Introduction to Robotics – [University / Year]
