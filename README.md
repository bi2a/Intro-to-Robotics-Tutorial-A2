# Introduction to Robotics Tutorial — Epson RC+ 7.0 & EBPro

Repository for the **Introduction to Robotics Tutorial** course, developed in **Epson RC+ 7.0** and **EasyBuilder Pro (EBPro)** by **Electromechanical Engineering** students at **UPTP – NTUST**.

---

## Team Members

* **Alma Segovia**
* **Bianca Garay**
* **Tamara Id**
* **Cristhian Guerreño**

**Program:** Electromechanical Engineering  
**Institution:** UPTP – NTUST  
**Course:** Introduction to Robotics – Tutorial / 2026  
**Software:** Epson RC+ 7.0, EasyBuilder Pro (EBPro), Autodesk Fusion 360 (3D parts)  
**Hardware:** Epson 6-axis robot with RC controller, suction cup, pneumatic cylinders, inductive proximity sensors, HMI (MT8071iP / MT8072iP series)

---

## Tasks

| Task | Title | What the robot does | Folder |
|:-:|---|---|---|
| 1 | Pick and Place | Moves 3 tokens and 3 blocks from the infeed to their pockets in a tray, aligning each part first | [Task 1](Task%201) |
| 2 | Stacking | Stacks 20 parts (10 tokens and 10 blocks) taken from two feeders | [Task 2](Task%202) |
| 3 | Bending Machine (custom task) | Takes a token or a block from a user, sorts it, and delivers the matching prize, with HMI control, alarms and automatic restock | [Task 3](Task%203) |

---

## Repository Structure

```
Intro-to-Robotics-Tutorial-A2/
├── README.md
├── Task 1/                  Pick and Place
│   ├── README.md
│   ├── PickAndPlace_GroupA2.zip     Epson RC+ project
│   ├── HMI_task1_2.emtp             HMI project
│   └── videos (real robot and simulation)
├── Task 2/                  Stacking
│   ├── README.md
│   ├── Stacking_GroupA2.zip         Epson RC+ project
│   ├── HMI_task1_2.emtp             HMI project
│   └── videos (real robot and simulation)
└── Task 3/                  Bending Machine
    ├── README.md
    ├── Task3_Final.zip              Epson RC+ project
    ├── HMI/                         HMI project and screen description
    ├── Documents/                   Wiring diagram and I/O tables
    ├── 3D Assets/                   STL and Fusion 360 files
    └── Videos/                      Real robot videos and setup photos
```

---

## Repository Contents

This repository contains **3 tasks** developed for the course.

### Included in All Tasks (Tasks 1–3)
1. **Real-world videos:** recordings of the physical execution of each task.
2. **Project files (`.zip`):** Epson RC+ 7.0 source code, configuration and project files exported in compressed format.
3. **HMI screens:** operator interface developed in **EasyBuilder Pro (EBPro)**.
4. **README:** goal, how it works, taught points and how to run each task.

### Tasks 1 and 2
5. **Simulation videos:** testing and validation inside the **Epson RC+ 7.0** simulator.

### Additional Files in Task 3 (Custom Task)
6. **Wiring documentation:** electrical and I/O connection diagrams for the custom setup.
7. **3D-printed parts (`.stl`) and design files (`.f3d`):** custom mechanical components for the sorting box, ramps, holders and prize station.
8. **Alarm and recovery logic:** the machine stops on a fault and waits for the operator's Reset on the HMI.

---

## How to Use This Repository

### Requirements

- **Epson RC+ 7.0** to open the robot projects.
- **EasyBuilder Pro (EBPro)** to open the `.emtp` HMI projects.
- **Autodesk Fusion 360** to edit the `.f3d` files (the `.stl` files can be printed directly).

### Run a task

1. Go to the folder of the task and download the project `.zip`.
2. Unzip it and open the `.sprj` file in Epson RC+ (*Project → Open*).
3. Build it (*Project → Build*).
4. **Simulator:** open the Simulator window and run `main`.
5. **Real robot:** check that the taught points and I/O match your cell, and run at low speed first.

Each task folder has its own README with the details.

### Load the HMI

1. Open the `.emtp` file in EBPro.
2. Compile the project and download it to the HMI over Ethernet.

---

## Videos

| Task | Real robot | Simulation |
|:-:|---|---|
| 1 | [YouTube](https://youtu.be/bWXKfAI9gy4?si=PNPuh6KUF80pVyn5) | [YouTube](https://youtu.be/nG1YV3mbdVw?si=VWqdF_goNt5eUo4l) |
| 2 | [YouTube](https://youtube.com/shorts/a9YpAPl2PuY?si=aGBVD5-gcm2ksyDJ) | [YouTube](https://youtu.be/xTSVXoWwXCc?si=odyUkRLpe50j4WZg) |
| 3 | [Videos folder](Task%203/Videos) | – |

---

## Authors

- Alma Segovia
- Bianca Garay
- Tamara Id
- Cristhian Guerreño
