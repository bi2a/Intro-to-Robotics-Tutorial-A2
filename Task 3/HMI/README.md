# Task 3 – HMI

Operator interface for the bending machine, developed in **EasyBuilder Pro (EBPro)**.

Project file: [HMI_task3_GroupA2.emtp](HMI_task3_GroupA2.emtp)

## Screen

Single window titled **BENDING MACHINE – Token and Block Distribution System**.

| Element | Address | Function |
|---|:-:|---|
| START button | bit 513 | Starts the cycle (only when idle) |
| STOP button | bit 514 | Stops the robot immediately |
| PAUSE button | bit 515 | Pauses the robot immediately |
| RESUME button | bit 516 | Continues after a pause |
| HOME button | bit 517 | Moves the robot to the safe position (only when idle) |
| RESET button | bit 518 | Clears a fault, or resets the restock counters if there is no fault |
| Status display | word 32 | Machine status as text |
| Alarm display | word 33 | Active alarm as text |
| Block restocks left | word 35 | Prizes left in the block restock box |
| Token restocks left | word 34 | Prizes left in the token restock box |

### Status texts (word 32)

| Value | Text |
|:-:|---|
| 0 | IDLE |
| 1 | RUNNING |
| 2 | PAUSED |
| 3 | CALL MANAGER |
| 4 | WAITING INPUT |

### Alarm texts (word 33)

| Value | Text |
|:-:|---|
| 0 | OK |
| 1 | TOKEN RESTOCK EMPTY |
| 2 | BLOCK RESTOCK EMPTY |
| 3 | BLOCK NOT CLEARED |
| 4 | TOKEN STOCK NOT DETECTED |
| 5 | BLOCK STOCK NOT DETECTED |

The texts must match the table above. If the code adds an alarm, add its text here too.

## Connection

- **HMI model:** MT8071iP / MT8072iP series, 800 × 480 `[CHECK: confirm the exact model]`
- **Controller:** Epson robot controller, IP `192.168.50.3` `[CHECK]`
- **Protocol:** `[CHECK: e.g. Modbus TCP]`
- **HMI IP:** `[CHECK]`

The buttons write the memory bits 513–518 of the controller, and the display objects read the output words 32–35 that the program writes in `HMI_Task`.

## How to download to the HMI

1. Open `HMI_task3_GroupA2.emtp` in EBPro.
2. Compile the project (*Project → Compile*).
3. Open the download window (*Project → Download*).
4. Choose **Ethernet** and enter the **IP of the HMI**.
5. Press **Download**.

### If the download fails

| Message | What to check |
|---|---|
| `check password, HMI IP and port no.` | The IP field is not empty and it is the IP of the HMI |
| | The PC and the HMI are in the same network (same first three numbers and mask) |
| | `ping` to the HMI IP answers |
| | Password and port in **Settings...** match the HMI |
| | Windows firewall or antivirus is not blocking EBPro |

## Related

- Robot program and alarm logic: [Task 3 README](../README.md)
