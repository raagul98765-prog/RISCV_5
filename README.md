📘 RISC-V 5-Stage Pipelined Processor (Verilog)
This repository contains a 5-stage pipelined RISC-V processor implemented in Verilog, following the standard RV32I ISA.
🔹 Pipeline Stages
IF – Instruction Fetch
ID – Instruction Decode & Register Fetch
EX – Execute / ALU Operations
MEM – Data Memory Access
WB – Write Back
🔹 Features
Modular RTL design (ALU, Control Unit, Register File, Memory)
Pipeline registers between stages
Basic hazard-aware pipeline structure
Testbenches for individual modules
Simulated using Icarus Verilog and GTKWave
🔹 Project Structure
Copy code

RTL/    → Processor RTL modules
TB/     → Testbenches
🔹 Tools Used
Verilog HDL
Icarus Verilog
GTKWave
🔹 Learning Outcomes
Deep understanding of RISC-V datapath and control
Practical pipeline implementation concepts
Hands-on experience with RTL simulation and debugging
