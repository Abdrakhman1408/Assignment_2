# Assignment 2 – Register and Memory Operations Analyzer

## A. Project Overview

This project demonstrates the basic operations of x86-64 registers, memory addressing modes, processor flags, and bitwise operations using NASM Assembly Language.

The main purpose is to understand how the processor stores and processes data, accesses memory, and performs arithmetic and logical operations.

The project includes:
- General-purpose registers.
- Register sizes and relationships.
- Special-purpose registers.
- Memory addressing modes.
- Processor flags (ZF, CF, SF, OF).
- Bitwise operations (AND, OR, XOR, NOT).

## B. Register Organization

### General-Purpose Registers

General-purpose registers are used to store data and perform calculations.

The main registers used in this assignment are:

| Register | Purpose |
|---|---|
| RAX | Accumulator |
| RBX | Base register |
| RCX | Counter |
| RDX | Data register |

### Register Sizes

Registers have different sizes:

| Size | Register |
|---|---|
| 64-bit | RAX |
| 32-bit | EAX |
| 16-bit | AX |
| 8-bit | AH, AL |

Smaller registers are parts of larger registers. Modifying AL or AX changes only the corresponding bits of RAX. Writing to EAX automatically clears the upper 32 bits of RAX.

### Special-Purpose Registers

| Register | Description |
|---|---|
| RIP | Instruction Pointer |
| RFLAGS | Processor Flags |
| RSP | Stack Pointer |
| RBP | Base Pointer |
| CS | Code Segment |
| DS | Data Segment |
| SS | Stack Segment |
| ES | Extra Segment |

### Screenshot 1 – Register Organization

![Register Organization](docs/screenshots/registers.png)

This screenshot demonstrates register values, register relationships, and special-purpose registers in the SASM debugger.

## C. Addressing Modes

Addressing modes define how instructions access operands.

The project demonstrates:

1. Register Addressing – Accessing data using registers.
2. Immediate Addressing – Using constant values directly.
3. Direct Memory Addressing – Accessing data using a memory label.
4. Register Indirect Addressing – Using a register containing a memory address.
5. Based-Indexed Addressing – Combining a base register and an index register.
6. Displacement Addressing – Using an additional offset to access memory.

### Effective Address Calculation

The effective address is calculated using:

`Address = Base + Index × Scale + Displacement`

Each array element occupies 8 bytes because it is a 64-bit integer. Therefore, the scale factor is 8.

### Screenshot 2 – Addressing Modes

![Addressing Modes](docs/screenshots/addressing.png)

This screenshot demonstrates different memory addressing methods and the retrieved array values.

## D. Processor Flags

Processor flags describe the results of arithmetic operations.

| Flag | Name | Description |
|---|---|---|
| ZF | Zero Flag | Set when the result is zero. |
| CF | Carry Flag | Indicates unsigned carry or borrow. |
| SF | Sign Flag | Reflects the most significant bit. |
| OF | Overflow Flag | Indicates signed arithmetic overflow. |

### Flag Experiment Results

| Operation | Result | ZF | CF | SF | OF |
|---|---|---|---|---|---|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

### Explanation

- ZF becomes 1 when the result is zero.
- CF becomes 1 when unsigned subtraction requires a borrow.
- SF becomes 1 when the most significant bit is 1.
- OF becomes 1 when signed arithmetic exceeds the allowed range.

### Screenshot 3 – Processor Flags

![Processor Flags](docs/screenshots/flags.png)

This screenshot demonstrates the processor flag experiments and their results in the SASM debugger.

## E. Bitwise Operations

Bitwise operations manipulate individual bits.

Initial values:

- Operand A = `0x3C` = `00111100`
- Operand B = `0x0F` = `00001111`

### Results

| Operation | Operand A | Operand B | Result |
|---|---|---|---|
| AND | 00111100 | 00001111 | 00001100 |
| OR | 00111100 | 00001111 | 00111111 |
| XOR | 00111100 | 00001111 | 00110011 |
| NOT | 00111100 | — | 11000011 |

### Explanation

- AND sets a bit to 1 only if both bits are 1.
- OR sets a bit to 1 if at least one bit is 1.
- XOR sets a bit to 1 if the bits are different.
- NOT inverts every bit.

The NOT instruction does not modify processor flags.

### Screenshot 4 – Bitwise Operations

![Bitwise Operations](docs/screenshots/bitwise.png)

This screenshot demonstrates the results of AND, OR, XOR, and NOT operations.

## F. Instructions to Compile and Run

### Requirements

- Windows operating system.
- SASM (SimpleASM).
- NASM assembler.
- x86-64 environment.

### Steps

1. Open SASM.
2. Open `register_analyzer.asm`.
3. Select NASM as the assembler.
4. Configure the x86-64 environment.
5. Click Build and Run.
6. Use the debugger to inspect registers, memory, and processor flags.
7. Use breakpoints to examine important instructions.

**Source file:** `src/register_analyzer.asm`

## G. Reflection

During this assignment, I learned how x86-64 registers work and how different register sizes are related. I also learned about special-purpose registers and how addressing modes allow the processor to access data in memory.

I gained practical experience with processor flags and bitwise operations. I understood the differences between Zero Flag, Carry Flag, Sign Flag, and Overflow Flag. One of the challenges was understanding register relationships and calculating memory addresses. Overall, this assignment improved my understanding of assembly language and computer architecture.

---

## Project Structure

```text
assignment2-register-analyzer/
│
├── src/
│   └── register_analyzer.asm
│
├── docs/
│   └── screenshots/
│       ├── registers.png
│       ├── addressing.png
│       ├── flags.png
│       └── bitwise.png
│
├── README.md
└── .gitignore
```

