# Digital Clock using Verilog

## Project Description

This project implements a **Digital Clock using Verilog HDL**. The clock keeps track of hours, minutes, and seconds using sequential logic and automatically updates the time based on the clock signal.

The design follows a 24-hour format and counts from **00:00:00 to 23:59:59**, after which it resets to **00:00:00**.

## Objective

* To design a digital clock using Verilog HDL.
* To understand sequential logic and counters.
* To implement hour, minute, and second counting.
* To understand cascading counters in digital systems.
* To verify the design using a Verilog testbench.

## Working Principle

The digital clock consists of three counters:

* **Seconds counter:** Counts from 0 to 59.
* **Minutes counter:** Counts from 0 to 59.
* **Hours counter:** Counts from 0 to 23.

The counting sequence is:

```text
00:00:00
     ↓
00:00:01
     ↓
00:00:02
     ↓
    ...
     ↓
00:00:59
     ↓
00:01:00
```

When the seconds counter reaches 59, it resets to 0 and increments the minutes counter.

When the minutes counter reaches 59, it resets to 0 and increments the hours counter.

When the clock reaches:

```text
23:59:59
```

the next state becomes:

```text
00:00:00
```

The reset input can also be used to initialize the clock to `00:00:00`.

## Technologies Used

* Verilog HDL
* Digital Logic Design
* Sequential Logic
* Counters
* Simulation/Testbench
* EDA Simulator

## Project Files

```text
Digital-Clock-Verilog/
│
├── digital_clock.v
├── digital_clock_tb.v
├── README.md
└── circuit_diagram.png
```

### File Description

* `digital_clock.v` — Main Verilog design containing the digital clock logic.
* `digital_clock_tb.v` — Testbench used to simulate and verify the digital clock.
* `README.md` — Project documentation.
* `circuit_diagram.png` — Circuit/block diagram of the digital clock.

## Expected Output

The simulation should show the clock counting in the following format:

```text
Time=0   | 00:00:00
Time=15  | 00:00:01
Time=25  | 00:00:02
Time=35  | 00:00:03
...
```

The clock should continue counting seconds, minutes, and hours correctly.

Example:

```text
00:00:58
00:00:59
00:01:00
00:01:01
```

After reaching:

```text
23:59:59
```

the clock should return to:

```text
00:00:00
```

## Real-World Applications

Digital clock systems are used in:

* Digital watches
* Electronic clocks
* Alarm clocks
* Digital display systems
* Electronic appliances
* Microcontroller-based timekeeping systems
* FPGA-based timing systems
* Industrial control systems

## Future Scope

The project can be further improved by adding:

* Seven-segment display output
* Real-time clock (RTC) integration
* Alarm functionality
* Stopwatch functionality
* Countdown timer
* 12-hour AM/PM mode
* FPGA hardware implementation
* Date and calendar display
* User-controlled time setting

## Conclusion

The **Digital Clock using Verilog** demonstrates the implementation of a basic timekeeping system using sequential logic and cascaded counters. The project provides practical understanding of counters, clock signals, reset logic, and Verilog-based digital system design.
