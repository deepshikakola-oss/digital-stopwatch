# ⏱️ Digital Stopwatch using Verilog HDL

## 📌 Overview

This project implements a basic Digital Stopwatch using Verilog HDL. It supports start, stop, resume, and reset operations while maintaining seconds and minutes counters.

This is a fundamental digital design project developed to practice Verilog coding and understand sequential logic, counters, and clock-driven operations.

## ⚙️ Features

- Implements start and stop functionality.
- Supports pause and resume operations.
- Resets the stopwatch to its initial state.
- Counts seconds and minutes.
- Automatically increments minutes after 59 seconds.
- Includes Verilog design and testbench code.

## 🛠️ Tools Used

- **Language:** Verilog HDL
- **Code Editor:** Visual Studio Code
- **Simulator:** Icarus Verilog
- **Output Viewer:** VS Code Terminal

## 📂 Project Structure
```text
Digital-Stopwatch/
│
├── design.v
├── testbench.v
└── README.md
```

## ▶️ Simulation

Compile the Verilog files:

```bash
iverilog -o stopwatch_sim design.v testbench.v
```

Run the simulation:

```bash
vvp stopwatch_sim
```

## 📊 Simulation Output

The simulation displays the stopwatch counting operations, including seconds and minutes, along with the start, stop, resume, and reset functionality.

## 🎯 Learning Outcomes

- Practiced writing Verilog design and testbench code.
- Understood sequential logic and clock-driven operations.
- Gained experience working with counters and registers.
- Learned to implement start, stop, resume, and reset operations.
- Strengthened the fundamentals of digital design.

## ⚠️ Limitations

- Does not include a clock divider for real-time one-second counting.
- Does not support hours counting.
- Does not include a seven-segment display interface.
- Does not implement physical push-button debouncing.
- Limited testbench coverage for boundary conditions and rollover cases.

## 🚀 Future Scope

- Implement a clock divider for real-time counting.
- Integrate a seven-segment display.
- Add hours counting.
- Implement button debouncing.
- Add lap-time functionality.

---

**A small fundamental project as another step in my RTL design journey!**
