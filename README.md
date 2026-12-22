# Assignment 2: Registers, Addressing Modes, Processor Flags, and Bitwise Operations

**Student:** Kerney Yersaiyn  
**Group:** IT-2604

## A. Project Overview

The purpose of this assignment is to understand x86-64 processor registers, memory addressing modes, processor flags, and bitwise operations using NASM assembly language.

The Register and Memory Operations Analyzer is designed to demonstrate how processor registers interact with memory and how different instructions affect data and processor flags.

## B. Register Organization

1. General-Purpose Registers

General-purpose registers are small storage locations inside the CPU. They are used to store data, addresses, and intermediate results during program execution.

In x86-64 architecture, the main general-purpose registers include RAX, RBX, RCX, RDX, RSI, RDI, RBP, and RSP. In this assignment, I mainly worked with RAX, RBX, RCX, and RDX.

2. Register Sizes and Relationships

The same physical register can be accessed using different sizes:

64-bit: RAX

32-bit: EAX

16-bit: AX

8-bit: AH and AL

AH represents the higher 8 bits of AX, while AL represents the lower 8 bits.

For example, when RAX contains 0x123456789ABCDEF0:

EAX = 0x9ABCDEF0

AX = 0xDEF0

AH = 0xDE

AL = 0xF0

Changing a smaller register affects the corresponding part of the larger register.

In the experiment, changing AL to 0x55 changed only the lowest 8 bits of RAX. Changing AX to 0x1122 changed the lowest 16 bits.

However, writing a value to EAX clears the upper 32 bits of RAX. This is a specific feature of x86-64 architecture.

After executing mov eax, 0xAABBCCDD, RAX becomes:

0x00000000AABBCCDD

The same register-size relationship applies to RBX, RCX, and RDX.

3. Special-Purpose Registers

Special-purpose registers have specific roles in processor operation. Unlike general-purpose registers, they are not intended for ordinary calculations.

Register

Purpose

RIP

Instruction Pointer. Stores the address of the next instruction to execute.

RFLAGS

Stores processor status flags, such as Zero Flag and Carry Flag.

RSP

Stack Pointer. Points to the current top of the stack.

RBP

Base Pointer. Commonly used as a reference point for a stack frame.

CS

Code Segment register. Related to the code segment.

DS

Data Segment register. Related to the data segment.

SS

Stack Segment register. Related to the stack segment.

ES

Extra Segment register. An additional segment register.

4. Observing Special-Purpose Registers

Using the SASM debugger, I inspected RIP, RSP, and RFLAGS during program execution.

RIP changes as the processor executes instructions. It points to the next instruction, so its value advances through the program or changes when a jump or function call occurs.

RSP changes when data is pushed onto or removed from the stack. RFLAGS stores information about the results of certain operations, for example whether an arithmetic result is zero or whether a carry occurred.

Segment registers were studied conceptually and were not modified.

### Register Experiment

![Register values before and after modifications](docs/screenshots/03-register-before.png)
![Register values after modifications](docs/screenshots/04-register-after.png)

## C. Addressing Modes

1. Register Addressing

Register addressing means that an instruction uses registers as its operands.

For example:

mov rax, rbx

The source operand is RBX, and the destination operand is RAX. The value from RBX is copied into RAX.

2. Immediate Addressing

Immediate addressing uses a constant value directly in an instruction.

For example:

mov rcx, 100

The value 100 is loaded directly into RCX. The source operand is the constant 100, and the destination is RCX.

3. Direct Memory Addressing

Direct addressing accesses data using a memory label.

For example:

mov rax, [rel numbers]

This instruction reads the first element of the numbers array and stores it in RAX.

4. Register Indirect Addressing

Register indirect addressing uses a register containing a memory address.

First, LEA loads the address of the array into RBX:

lea rbx, [rel numbers]

Then the instruction:

mov rax, [rbx]

reads the value stored at that address.

5. Based-Indexed Addressing

Based-indexed addressing calculates an effective address using a base register and an index register.

For example:

mov rax, [rbx + rcx*8]

RBX contains the base address of the array. RCX contains the index, and 8 is the scale factor.

The effective address is calculated as:

Base + Index × Scale

Since each element is a 64-bit integer, each element occupies 8 bytes.

6. Displacement Addressing

Displacement addressing uses a base address and a constant offset.

For example:

[rbx + 8] accesses the second element.

[rbx + 16] accesses the third element.

[rbx + 32] accesses the fifth element.

The offset depends on the size of each array element.

7. Results

The program stores the retrieved values in separate memory variables. The debugger is used to verify that the values match the expected array elements.

### Screenshots

![Addressing Modes Code](docs/screenshots/05-addressing-code.png)

![Addressing Modes Results](docs/screenshots/06-addressing-results.png)

## D. Processor Flags

The RFLAGS register stores status flags that describe the results of processor operations. This assignment focuses on four flags:

- **ZF (Zero Flag):** Set to 1 when an operation produces zero.
- **CF (Carry Flag):** Indicates an unsigned carry or borrow.
- **SF (Sign Flag):** Represents the most significant bit of the result.
- **OF (Overflow Flag):** Indicates signed arithmetic overflow.

### 1. Flag Experiments

Three arithmetic experiments were implemented using NASM instructions.

| Operation | Result | ZF | CF | SF | OF |
|---|---:|---:|---:|---:|---:|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

### 2. Analysis

In the first experiment, subtracting 25 from 25 produces zero, so the Zero Flag is set.

In the second experiment, subtracting 5 from 3 produces a borrow in unsigned arithmetic. Therefore, CF is set. The most significant bit of the 16-bit result is also 1, so SF is set.

In the third experiment, adding 1 to the maximum positive signed 8-bit value (127) produces 0x80. This causes signed overflow, setting OF. The most significant bit is also 1, setting SF.

Unsigned carry and signed overflow describe different conditions: CF indicates an unsigned carry or borrow, while OF indicates that a signed result cannot be represented in the available number of bits.

### 3. Debugger Verification

The experiments were inspected using the SASM debugger. Breakpoints were placed immediately after each arithmetic operation to observe the resulting registers and RFLAGS.

**Screenshots:**

![Zero Flag](docs/screenshots/07-zero-flag.png)

![Carry and Sign Flags](docs/screenshots/08-carry-sign-flags.png)

![Overflow Flag](docs/screenshots/09-overflow-flag.png)



## E. Bitwise Operations

Bitwise operations work directly with individual bits of binary values. This program demonstrates four operations using 8-bit registers (`AL`).

The initial operands are:

- `bit_a = 0x3C` = `00111100`
- `bit_b = 0x0F` = `00001111`

### Operations and Results

| Operation | Operand A | Operand B | Result |
|---|---|---|---|
| AND | 0x3C | 0x0F | 0x0C |
| OR | 0x3C | 0x0F | 0x3F |
| XOR | 0x3C | 0x0F | 0x33 |
| NOT | 0x3C | — | 0xC3 |

### Binary Representation

| Operation | Binary Result |
|---|---|
| AND | `00001100` |
| OR | `00111111` |
| XOR | `00110011` |
| NOT | `11000011` |

AND sets a bit to 1 only when both corresponding bits are 1. OR sets a bit to 1 when at least one corresponding bit is 1. XOR sets a bit to 1 when the corresponding bits are different. NOT inverts every bit of its operand.

All four results are stored in separate memory variables and verified using the SASM debugger.

### Screenshots

**Bitwise Operations Code**

![Bitwise code](docs/screenshots/10-bitwise-code.png)

**Bitwise Operation Results**

![Bitwise results](docs/screenshots/11-bitwise-results.png)


## F. Instructions to Compile and Run

### Requirements
- Ubuntu 24.04 LTS (WSL2)
- NASM assembler
- GCC
- SASM IDE

### Running the Program
1. Open the project in SASM.
2. Open `src/register_analyzer.asm`.
3. Select the appropriate x86-64 architecture and NASM assembler settings.
4. Assemble and run the program.
5. Use the debugger to inspect register values, memory contents, and processor flags.

The program demonstrates register operations, addressing modes, processor flags, and bitwise operations.


## G. Reflection

During this assignment, I learned how general-purpose registers work and how different register sizes are related. I also practiced several addressing modes, including direct, indirect, and indexed addressing. Working with processor flags helped me understand how arithmetic operations affect the CPU status flags, while bitwise operations demonstrated how individual bits can be manipulated.

One of the main challenges was verifying the results using the debugger and understanding how values are stored in memory. I used SASM and GDB to inspect registers, memory variables, and processor flags. This assignment improved my understanding of x86-64 assembly language and helped me become more familiar with low-level program execution.
