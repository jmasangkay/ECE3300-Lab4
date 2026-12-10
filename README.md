# Lab 4 - Registers

## Overview

The purpose of this lab is to understand how registers
store, retrieve, and update digital data using Verilog
and the Nexys A7-100T FPGA board.

## Part 1 - Register File

A register file was designed using 128 four-bit registers.
Decoders select the read and write addresses, while
tri-state buffers allow only the selected register to
send data to the read output.

### Board Controls

| Component | Function |
|-----------|----------|
| SW0-SW3 | Data input |
| SW4-SW10 | Register address |
| SW15 DOWN | Write address selection |
| SW15 UP | Read address selection |
| BTND | Store data |
| Seven-segment display | Display stored data |

### Register File Testbench

![Register File Simulation 1](Simulation/Screenshots_Lab4/Screenshot%202026-12-02%20190152.png)

![Register File Simulation 2](Simulation/Screenshots_Lab4/Screenshot%202026-12-02%20190323.png)

### Register File Application Testbench

![Register File Application 1](Simulation/Screenshots_Lab4/Screenshot%202026-12-02%20190804.png)

![Register File Application 2](Simulation/Screenshots_Lab4/Screenshot%202026-12-02%20190826.png)

### Flip-Flop Utilization

**Question: How many flip-flops are being used on the board?**

According to the Vivado utilization report, the register
file application uses 529 flip-flops.

| Component | Flip-Flops |
|-----------|-----------|
| 128 four-bit registers | 512 |
| Write address register | 7 |
| Read address register | 7 |
| Pushbutton circuit | 3 |
| **Total** | **529** |

![Slice Registers Utilization Report](Simulation/Screenshots_Lab4/Screenshot%202026-12-02%20194214.png)

### FPGA Video Demonstration

[Watch Part 1 Video Demo](https://drive.google.com/file/d/1GI2smyGhm3J5nwKS9b5EuEvPBdbNPUHm/view?usp=drivesdk)

## Part 2 - Accumulator

A 4-bit accumulator was designed to perform addition
and subtraction. The previous result is stored in a
register and reused in the next calculation.

### Board Controls

| Component | Function |
|-----------|----------|
| SW0-SW3 | Input number |
| SW15 DOWN | Addition |
| SW15 UP | Subtraction |
| BTND | Execute calculation |
| CPU Reset | Clear stored result |
| Seven-segment display | Display current result |

### Accumulator Testbench

![Accumulator Simulation 1](Simulation/Screenshots_Lab4/Screenshot%202026-12-02%20192119.png)

![Accumulator Simulation 2](Simulation/Screenshots_Lab4/Screenshot%202026-12-02%20192140.png)

### Accumulator Application Testbench

![Accumulator Application 1](Simulation/Screenshots_Lab4/Screenshot%202026-12-02%20192531.png)

![Accumulator Application 2](Simulation/Screenshots_Lab4/Screenshot%202026-12-02%20192547.png)

### FPGA Video Demonstration

[Watch Part 2 Video Demo](https://drive.google.com/file/d/1y69p2tbln85fljbGUOlTYUn35FuURlxC/view?usp=drivesdk)

## Additional Simulation

### Timer Testbench (timer_tb.v)

![Timer Testbench Simulation](Simulation/Screenshots_Lab4/Screenshot%202026-12-02%20220104.png)

## Block Diagram

![Lab 4 Diagram](Lab%204%20-%20Diagram.png)(https://github.com/jmasangkay/ECE3300-Lab4/blob/main/Diagram/Lab%204%20-%20Diagram.png)

## Results

- Register file testbench: Passed
- Register file application testbench: Passed
- Accumulator testbench: Passed
- Accumulator application testbench: Passed
- Part 1 FPGA board testing: Passed
- Part 2 FPGA board testing: Passed
- Total flip-flops used in Part 1: 529

## Tools Used

- Vivado 2022.2
- Verilog HDL
- Nexys A7-100T FPGA Board

## Conclusion

Both the register file and accumulator were successfully
implemented, simulated, and tested on the FPGA board.
This lab demonstrated how registers are used to store,
retrieve, and manipulate digital information.
