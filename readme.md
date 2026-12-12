# CPU Scheduling Simulation (Bash Script)

**Alexandria University — Faculty of Science**  
**Software Industrial and Multimedia (SIM) — Spring 2026/2027**  
**Course:** Operating Systems (Final Project)

---

## Overview

This project implements a **CPU Scheduling Simulator** using **Bash Script**. The simulator accepts process details from the user and determines the execution order, Gantt Chart, and performance metrics based on **Priority Scheduling** combined with **Shortest Job First (SJF — Non-Preemptive)** for tie-breaking.

### Scheduling Rules
* **Priority Rule:** Processes with a **smaller priority number** have a **higher priority** (e.g., Priority `1` is served before Priority `2`).
* **Tie-Breaking Algorithm:** When two or more arrived processes share the same highest priority, **SJF (Non-Preemptive)** selects the process with the shortest Burst Time (and earliest Arrival Time if Burst Times are equal).
* **Arrival Time & CPU Idle:** Only processes with `Arrival Time <= Current Time` are considered. If no process is ready, the CPU remains `IDLE` until the next process arrives.

---

## Project Structure

| File | Description |
| :--- | :--- |
| `main.sh` | Main interactive Bash script that validates input, runs the scheduling algorithm, prints the Gantt Chart, and calculates `CT`, `TAT`, `WT`, and averages. |
| `test_cases.sh` | Automated test runner executing the three required test scenarios against `main.sh`. |
| `Testing_Report.pdf` | Documentation containing manual calculations (Expected Results) and terminal screenshots (Actual Results) for all test cases. |
| `README.md` | Project overview, rules, team roles, and execution instructions. |

---

## How to Run

1. **Grant execution permissions to the scripts:**
   ```bash
   chmod +x main.sh test_cases.sh
   ```

2. **Run the interactive simulator:**
   ```bash
   ./main.sh
   ```
   Follow the prompts to enter the number of processes, followed by each process's `Process ID`, `Burst Time (> 0)`, `Arrival Time (>= 0)`, and `Priority (>= 0)`.

3. **Run all automated test scenarios:**
   ```bash
   ./test_cases.sh
   ```
   *(Optional)* Save the test outputs to a text file:
   ```bash
   ./test_cases.sh > actual_results.txt
   ```

---

## Test Scenarios Covered

1. **Scenario 1:** All processes arrive at `Time = 0` (includes equal priorities to demonstrate SJF tie-breaking).
2. **Scenario 2:** Processes arrive at different times with no CPU idle period (includes equal priorities).
3. **Scenario 3:** Processes arrive at different times including a `CPU IDLE` interval (includes equal priorities).

---

## Team Members

| Member | Name | Role |
| :--- | :--- | :--- |
| Member 1 | Hassan | Input & Data Validation |
| Member 2 | Mazen | Priority Scheduling & SJF Tie-Breaking Logic |
| Member 3 | Omar | Process Execution, Idle Handling & Time Calculations |
| Member 4 | Rahma | Execution Sequence, Gantt Chart & Result Display |
| Member 5 | Habiba | Integration, Automated Testing, Verification & Documentation |