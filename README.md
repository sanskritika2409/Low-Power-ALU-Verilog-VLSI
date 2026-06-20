# ⚡ Low-Power ALU Design using Verilog

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![VLSI](https://img.shields.io/badge/Domain-VLSI-orange)
![Simulation](https://img.shields.io/badge/Simulation-Icarus%20Verilog-green)
![Dashboard](https://img.shields.io/badge/UI-Streamlit-red)
![FPGA](https://img.shields.io/badge/FPGA-Ready-purple)

---

# 📌 Project Overview

This project implements a **parameterized Low-Power Arithmetic Logic Unit (ALU)** using Verilog HDL.

The ALU supports arithmetic, logical, shift, and comparison operations with additional low-power design concepts such as:

- Enable-based clock control
- Operand isolation concept
- Low switching activity design approach
- Flag generation
- RTL simulation and verification

The project demonstrates concepts used in modern processors, microcontrollers, DSP systems, and embedded VLSI designs.

---

# 🎯 Objectives

- Design a complete ALU using Verilog
- Implement multiple arithmetic and logic operations
- Generate processor status flags
- Introduce low-power RTL techniques
- Verify functionality using simulation
- Provide visualization using Streamlit dashboard
- Create a GitHub-ready VLSI portfolio project

---

# 🏗️ System Architecture


```

```
    Operand A
        |
        |
    Operand B
        |
        ↓

  Opcode Decoder

        |
```

---

Arithmetic Unit

Logic Unit

Shift Unit

Comparator

---

```
        |

Low Power Control

        |

    ALU Output

        |

  Flag Generation
```

(Zero, Carry, Overflow, Negative)

```

---

# ⚙️ ALU Operations


| Opcode | Operation |
|-------|-----------|
|0000|Addition|
|0001|Subtraction|
|0010|AND|
|0011|OR|
|0100|XOR|
|0101|NOT A|
|0110|Shift Left|
|0111|Shift Right|
|1000|Increment|
|1001|Decrement|
|1010|Compare|

---

# 🔋 Low Power Design Concept

Power consumption in digital circuits mainly depends on switching activity.

This project uses:

## Enable Based Control

When ALU is disabled:

- unnecessary computation is avoided
- output registers hold previous value
- switching activity reduces


## Operand Isolation

Unused functional blocks receive controlled inputs to reduce unnecessary transitions.

---

# 🧰 Tools Used


| Tool | Purpose |
|-|-|
|Verilog|RTL Design|
|Icarus Verilog|Simulation|
|GTKWave|Waveform Analysis|
|Yosys|Synthesis|
|Streamlit|Dashboard Visualization|
|Vivado|FPGA Implementation (Optional)|


---

# 📂 Project Structure


```

Low-Power-ALU-Verilog

│
├── rtl
│   ├── alu.v
│   └── adder.v
│
├── tb
│   └── alu_tb.v
│
├── dashboard
│   └── app.py
│
├── scripts
│   └── synth.ys
│
├── constraints
│   └── alu.xdc
│
├── simulation
│
├── waveforms
│
├── reports
│
├── images
│
├── docs
│
├── README.md
│
└── requirements.txt

```

---

# 📸 Project Screenshots


## Project Structure

![Project Structure](images/project_structure.png)


---

# 📊 Streamlit ALU Dashboard


Interactive dashboard to visualize:

- Operand inputs
- Opcode selection
- ALU result
- Flags
- Low power mode


![Dashboard](images/dashboard.png)


![Dashboard Operation](images/dashboard1.png)


![Dashboard Operation](images/dashboard2.png)


![Dashboard Operation](images/dashboard3.png)


---

# 🧪 Simulation Flow


Compile:


```

iverilog -g2012 -o alu_sim rtl/alu.v tb/alu_tb.v

```


Run:


```

vvp alu_sim

```


Generate waveform:


```

gtkwave waves.vcd

```


---

# ✅ Verification


The testbench verifies:

✔ Arithmetic operations  
✔ Logic operations  
✔ Shift operations  
✔ Comparison  
✔ Enable behavior  
✔ Flag generation  


---

# 📈 Output Flags


| Flag | Meaning |
|-|-|
|Z|Result is Zero|
|N|Negative Result|
|C|Carry Generated|
|V|Overflow|


---

# 🖥️ FPGA Implementation


The design can be implemented on FPGA boards:

Flow:

```

Verilog RTL

↓

Vivado Synthesis

↓

Implementation

↓

Bitstream Generation

↓

FPGA Testing

```


Possible mapping:

- Switches → Inputs
- LEDs → Output
- Seven Segment → Result Display


---

# 📊 Synthesis & Power Analysis


Future analysis:

- Area utilization
- Timing report
- Switching activity
- Power estimation


Tools:

- Yosys
- OpenSTA
- Vivado Power Analyzer


---

# 🌍 Real World Applications


This design concept is used in:


- CPUs
- Microcontrollers
- DSP processors
- IoT chips
- Mobile processors
- AI accelerators


Low power optimization helps:

- increase battery life
- reduce heat
- improve reliability


---

# 🚀 Future Improvements


- 16/32 bit scalable ALU
- Carry Look Ahead Adder
- Advanced SystemVerilog verification
- FPGA hardware demo
- SAIF based power analysis
- Clock gating cells
- Pipelined ALU


---

# 👨‍💻 Author


**Sanskritika Awasthi**

VLSI | Digital Design | Verilog | FPGA


---

# ⭐ Learning Outcomes


Through this project:

- Learned RTL design
- Implemented processor datapath concepts
- Practiced Verilog verification
- Understood low-power VLSI techniques
- Built industry-style documentation

---

