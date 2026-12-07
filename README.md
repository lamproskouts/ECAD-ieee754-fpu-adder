# 2-Stage Pipelined IEEE 754 Floating-Point Adder & MAX7219 SPI Controller on FPGA

Design, RTL verification, and FPGA hardware implementation of an IEEE 754 Single-Precision (32-bit) Floating-Point Adder in Verilog HDL, featuring a balanced 2-stage pipeline architecture and a custom SPI serial interface driving an 8-digit 7-segment display via a MAX7219 driver IC.

## Repository Structure

* **`1_single_cycle_adder/`**: Baseline single-cycle IEEE 754 single-precision floating-point adder RTL, self-checking testbench (`testbench.v`), and test vectors (`vectors.hex`).
* **`2_pipelined_2stage_adder/`**: Balanced 2-stage pipelined architecture designed to reduce critical path delay and increase maximum operating frequency ($f_{max}$).
* **`3_fpga_rom_7seg/`**: FPGA integration featuring an on-chip 10x64-bit ROM storing test operands, hardware push-button debouncing (`debounce.v`), and multiplexed 7-segment display drivers.
* **`4_max7219_spi_controller/`**: Custom FSM-based SPI master controller transmitting 16-bit packets (register address + display data) at 1 MHz to display the full 32-bit hexadecimal result across 8 seven-segment digits via MAX7219.
* **`docs/report_gr.pdf`**: Detailed technical report (in Greek) covering RTL design methodology, ModelSim simulation waveforms, timing analysis, and FPGA hardware verification.

## Architecture Overview

1. **Exponent Comparison & Mantissa Alignment**: Compares 8-bit biased exponents, selects the larger exponent, and right-shifts the smaller mantissa (including the implicit hidden bit) by the exponent difference.
2. **Sign-Magnitude to Two's Complement & Addition**: Converts aligned significands to two's complement without precision loss, performs addition, and converts the sum back to sign-magnitude representation.
3. **Post-Normalization**: Normalizes the resulting mantissa and adjusts the exponent accordingly.
4. **MAX7219 SPI Interface**: Divides the 100 MHz system clock down to 1 MHz and drives `CS`, `CLK`, and `DIN` via a 4-state FSM (`IDLE`, `ADDRESS`, `TX_DATA`, `FINISHED`) to initialize control registers and update all 8 display digits.

## Tools & Technologies
* **HDL**: Verilog
* **Simulation & Verification**: ModelSim
* **Synthesis & Implementation**: Xilinx ISE / WebISE (100 MHz system clock)
* **Communication Protocol**: SPI (MAX7219 serial interface)