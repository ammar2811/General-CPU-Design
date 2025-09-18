# General Purpose CPU Design (VHDL on FPGA)

## 📌 Overview
This project implements a simple general-purpose 8-bit CPU using VHDL and Quartus, deployed on an Altera FPGA board.  
The CPU integrates four main subsystems: Control Unit, ALU Core, Register Storage Units, and Output Display.  
It was built as part of the COE328: Digital Systems course (Lab 6).

## ⚙️ Features
- 8-bit general-purpose processing unit
- Custom-designed ALU supporting 9+ arithmetic and logical operations
- FSM-based Control Unit with 4x16 decoder for operation selection
- Register-based input storage and synchronous data transfer
- Real-time output on 7-segment displays

## 🧠 Architecture
- **Registers:** Temporarily store two 8-bit inputs `A` and `B`
- **Control Unit:** FSM cycles through states and uses a 4x16 decoder to issue microcode instructions
- **ALU Core:** Executes the selected operation on inputs and outputs 8-bit result
- **Display:** Outputs shown in simulation waveforms and on physical 7-segment displays

- ## 🚀 Setup
1. Install Intel Quartus Prime (Lite or Standard Edition)
2. Clone this repository
3. Open the `.qpf` project file in Quartus
4. Compile and run functional simulation to verify outputs
5. Program the bitstream onto an Altera FPGA development board

## 💡 Future Enhancements
- Extend ALU with additional bitwise and shift operations
- Implement basic instruction memory and program counter for more CPU-like behavior

## 📜 License
This project is licensed under the MIT License.
