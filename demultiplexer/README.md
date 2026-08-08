# 1:4 Demultiplexer using Verilog

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Simulation](https://img.shields.io/badge/Simulation-Icarus%20Verilog-green)
![Waveform](https://img.shields.io/badge/Waveform-GTKWave-orange)

## 📌 Project Overview

This project implements a **1-to-4 Demultiplexer (DEMUX)** using Verilog HDL.

A demultiplexer is a combinational digital circuit that takes a single input and routes it to one of multiple outputs based on the values of the select lines.

In this project, one input signal is routed to one of four outputs using two select lines.

---

## 🎯 Objectives

* Understand the working principle of a demultiplexer.
* Design a 1-to-4 DEMUX using Verilog HDL.
* Create a Verilog testbench.
* Verify all possible select-line combinations.
* Generate and analyze simulation waveforms.
* Upload and document the project on GitHub.

---

## 🔧 Design Specifications

| Parameter       | Description          |
| --------------- | -------------------- |
| Circuit         | 1-to-4 Demultiplexer |
| Data Input      | D                    |
| Select Inputs   | S1, S0               |
| Outputs         | Y0, Y1, Y2, Y3       |
| HDL             | Verilog              |
| Simulator       | Icarus Verilog       |
| Waveform Viewer | GTKWave              |

---

## 📐 Block Diagram

```text
                 ┌─────────────────┐
                 │                 │
       D ───────►│                 │──────► Y0
                 │                 │──────► Y1
      S1 ───────►│     1 : 4       │──────► Y2
      S0 ───────►│    DEMUX        │──────► Y3
                 │                 │
                 └─────────────────┘
```

The input `D` is routed to one of the four outputs depending on `S1` and `S0`.

---

## 📊 Truth Table

| S1 | S0 | D | Y0 | Y1 | Y2 | Y3 |
| -- | -- | - | -- | -- | -- | -- |
| 0  | 0  | 0 | 0  | 0  | 0  | 0  |
| 0  | 0  | 1 | 1  | 0  | 0  | 0  |
| 0  | 1  | 0 | 0  | 0  | 0  | 0  |
| 0  | 1  | 1 | 0  | 1  | 0  | 0  |
| 1  | 0  | 0 | 0  | 0  | 0  | 0  |
| 1  | 0  | 1 | 0  | 0  | 1  | 0  |
| 1  | 1  | 0 | 0  | 0  | 0  | 0  |
| 1  | 1  | 1 | 0  | 0  | 0  | 1  |

---

## 🧮 Boolean Expressions

The output equations are:

```text
Y0 = D · S1' · S0'
Y1 = D · S1' · S0
Y2 = D · S1 · S0'
Y3 = D · S1 · S0
```

Only one output is active at a time when `D = 1`.

---

## 📁 Project Structure

```text
1-to-4-demultiplexer-verilog/
│
├── README.md
│
├── src/
│   └── demux1to4.v
│
├── testbench/
│   └── demux1to4_tb.v
│
└── simulation/
    ├── waveform.vcd
    └── demux_waveform.png
```

---

## 💻 Verilog Implementation

The DEMUX is implemented using a Verilog `case` statement.

```verilog
always @(*) begin

    Y0 = 1'b0;
    Y1 = 1'b0;
    Y2 = 1'b0;
    Y3 = 1'b0;

    case ({S1, S0})
        2'b00: Y0 = D;
        2'b01: Y1 = D;
        2'b10: Y2 = D;
        2'b11: Y3 = D;
    endcase

end
```

---

## 🧪 Testbench

The testbench tests:

1. All four select-line combinations.
2. `D = 0`.
3. `D = 1`.
4. Correct routing of the input to the selected output.
5. Waveform generation using a VCD file.

---

## ▶️ Running the Simulation

### 1. Compile the Verilog files

From the project root directory:

```bash
iverilog -o demux_sim src/demux1to4.v testbench/demux1to4_tb.v
```

### 2. Run the simulation

```bash
vvp demux_sim
```

### 3. Open the waveform

```bash
gtkwave waveform.vcd
```

Add the following signals to the waveform viewer:

```text
D
S1
S0
Y0
Y1
Y2
Y3
```

---

## 📈 Simulation Result

The simulation confirms that the input signal is routed to the correct output according to the select lines.

```text
S1 S0       Selected Output
----------------------------
0  0   →       Y0
0  1   →       Y1
1  0   →       Y2
1  1   →       Y3
```

For example, when:

```text
D  = 1
S1 = 1
S0 = 0
```

the output is:

```text
Y0 = 0
Y1 = 0
Y2 = 1
Y3 = 0
```

This confirms correct DEMUX operation.

---

## 🛠️ Tools Used

* **Verilog HDL** – Hardware description
* **Icarus Verilog** – Compilation and simulation
* **GTKWave** – Waveform visualization
* **Git** – Version control
* **GitHub** – Project hosting

---

## 🌐 Applications of Demultiplexers

Demultiplexers are commonly used in:

* Data routing
* Communication systems
* Digital systems
* Memory addressing
* Processor datapaths
* Control systems
* Signal distribution

---

## ✅ Conclusion

A 1-to-4 demultiplexer was successfully designed using Verilog HDL.

The testbench verified all possible combinations of the select lines and tested both input conditions. The simulation waveform confirms that the input signal is correctly routed to the selected output.

This project demonstrates the fundamental concept of data routing and selection in digital logic design.
