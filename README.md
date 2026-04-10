# Sequence Detector (101010) using FSM in Verilog

---

## Overview

This project implements a **sequence detector for the binary pattern `101010`** using Verilog HDL.
The system analyzes a serial input stream and outputs `1` whenever the sequence is detected.

---

## Design Concept

The design is based on a **Moore Finite State Machine (FSM)**.

* Output depends only on the current state
* Each state represents partial progress in detecting the sequence
* Supports **overlapping sequence detection**

---

## State Representation

Each state corresponds to how much of the sequence has been matched:

```text
S0 → No match  
S1 → 1  
S2 → 10  
S3 → 101  
S4 → 1010  
S5 → 10101  
S6 → 101010 (Detected)
```

---

## Working Principle

* Input `A` is read at every clock cycle
* FSM transitions between states based on input
* When state `S6` is reached → output = `1`
* FSM continues operation for overlapping sequences

---

## Example

```text
Input  : 1 0 1 0 1 0 1 0  
Output : 0 0 0 0 0 1 0 1
```

 Sequence is detected multiple times due to overlapping

---

##  Project Structure

```text
verilog-sequence-detector/
├── sequence.v        // FSM design
├── sequence_tb.v     // Testbench
└── README.md
```

---

## Module Description

### 🔹 Inputs

* `clk` → Clock signal
* `rst` → Reset signal
* `A` → Serial input

### 🔹 Output

* `out` → High when sequence `101010` is detected

---

## Testbench & Verification

The testbench (`sequence_tb.v`) verifies:

* Detection of sequence `101010`
* Overlapping behavior
* Random input testing using `$random`

---

## Features

* Moore FSM implementation
* Overlapping sequence detection
* Synthesizable Verilog design
* Includes comprehensive testbench

---

##  Tools Used

* Verilog HDL
* Xilinx Vivado (Simulation & Synthesis)

---

##  Future Improvements

* Mealy FSM implementation (faster response)
* Parameterized sequence detection
* Multiple pattern detection

---

##  Author

**Kaustav Kumar Kandukuri**
Electronics & Communication Engineering Student

---

##  Acknowledgment

This project demonstrates FSM-based sequence detection and digital design concepts using Verilog.
