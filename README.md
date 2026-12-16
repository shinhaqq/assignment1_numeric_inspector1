# assignment1_numeric_inspector1

## A. Project Overview
This project implements **Assignment 1: Numeric Data Inspector** in **x86-64 NASM** assembly using the **SASM** IDE (`src/numeric_inspector.asm`). It demonstrates how integers of different widths (`byte`, `word`, `dword`, `qword`) and signedness are represented in memory, moved into CPU registers (`MOV`, `MOVZX`), stored in `.bss`, and processed using unsigned and signed arithmetic (`ADD`, `SUB`, `IMUL`, `DIV`, and signed `ADD`).

## B. Environment and Program Structure
- **Environment:** SASM IDE configured for **x86-64** with **NASM** (Intel syntax).
- **Sections:**
  - `.data`: Initialized values (`byte_value`, `word_value`, `dword_value`, `qword_value`, `first_number`, `second_number`, `signed_number`) and the constant `MULTIPLIER equ 3`.
  - `.bss`: Reserved memory (`resb`, `resw`, `resd`, `resq`) for saved copies and arithmetic results (`add_result`, `sub_result`, `mul_result`, `div_quotient`, `div_remainder`, `signed_result`).
  - `.text`: Executable instructions starting at `global main` and `main:`.
- **Execution & Registers:** Execution begins at `main`. General-purpose registers (`RAX`, `RBX`, `RCX`, `RDX`) hold operands and intermediate/final results, while `RIP` tracks the next instruction to execute.

## C. Data Representation
- **Variables, Directives, and Sizes:**
  - `byte_value` (`db 0x2A`): 1 byte (8 bits)
  - `word_value` (`dw 0x1234`): 2 bytes (16 bits)
  - `dword_value` (`dd 0x12345678`): 4 bytes (32 bits)
  - `qword_value` (`dq 0x1122334455667788`), `first_number` (`dq 125`), `second_number` (`dq 8`), `signed_number` (`dq -37`): 8 bytes (64 bits) each
- **`db`, `dw`, `dd`, and `dq`:** Allocate initialized data of 1 byte (8 bits), 2 bytes (16 bits), 4 bytes (32 bits), and 8 bytes (64 bits), respectively.
- **Variable vs. Constant (`equ`):** A memory variable (such as `first_number` with `dq`) reserves storage that can be read or updated during execution, whereas `MULTIPLIER equ 3` is an assembly-time constant substituted by NASM without occupying a runtime memory variable.
- **Number Systems & `42`:** Binary (base 2) uses `0–1`, decimal (base 10) uses `0–9`, and hexadecimal (base 16) uses `0–9` and `A–F`. Decimal `42` is `101010` (`00101010` in 8 bits) in binary and `0x2A` in hexadecimal.
- **Bit Widths:** Byte = `8` bits, word = `16` bits, doubleword = `32` bits, quadword = `64` bits.
- **Signed vs. Unsigned & Two's Complement:** Unsigned numbers represent non-negative values (`>= 0`), while signed numbers use two's complement (invert bits and add `1`) for negative values such as `-37` (`0xFFFFFFFFFFFFFFDB` in 64-bit hex).
- **Little-Endian (`qword_value = 0x1122334455667788`):** Little-endian stores the least significant byte at the lowest memory address, giving byte order from lowest to highest address: `88 77 66 55 44 33 22 11`.
- **Registers vs. Memory, `MOV` vs. `MOVZX`, and `RIP`:** CPU registers are faster than RAM. `MOV` copies matching widths (writing `EAX` also zero-extends the upper 32 bits of `RAX`), while `MOVZX` explicitly zero-extends narrower 8-bit or 16-bit operands into wider registers. `RIP` holds the address of the next instruction.

## D. Implementation and Results
Data transfers load values via `MOV` and `MOVZX` and store copies in `.bss`. Arithmetic instructions compute `ADD` (`125 + 8 = 133`), `SUB` (`125 - 8 = 117`), `IMUL` (`125 * 8 = 1000`), unsigned `DIV` (`RDX = 0`, dividend in `RDX:RAX`, divisor in `RCX` -> quotient `15` in `RAX`, remainder `5` in `RDX`), and signed `ADD` (`-37 + 8 = -29`).

| Operation / Variable | Instruction | Expected Result | Actual Result |
| :--- | :--- | :--- | :--- |
| Addition (`add_result`) | `ADD` (`125 + 8`) | `133` (`0x85`) | `133` |
| Subtraction (`sub_result`) | `SUB` (`125 - 8`) | `117` (`0x75`) | `117` |
| Multiplication (`mul_result`) | `IMUL` (`125 * 8`) | `1000` (`0x03E8`) | `1000` |
| Unsigned Division Quotient (`div_quotient`) | `DIV` (`125 / 8`) | `15` (`0x0F`) | `15` |
| Unsigned Division Remainder (`div_remainder`) | `DIV` (`125 % 8`) | `5` (`0x05`) | `5` |
| Signed Addition (`signed_result`) | `ADD` (`-37 + 8`) | `-29` (`0xFFFFFFFFFFFFFFE3`) | `-29` |

### Screenshots
![Memory Result](https://github.com/shinhaqq/assignment1_numeric_inspector1/blob/main/memory_result.png?raw=true)
![Register Result](https://github.com/shinhaqq/assignment1_numeric_inspector1/blob/main/register_result.png?raw=true)
![Register Result2](https://github.com/shinhaqq/assignment1_numeric_inspector1/blob/main/register_result2.png?raw=true)

## E. Instructions to Assemble and Run
1. Open `src/numeric_inspector.asm` in **SASM**.
2. In **Settings**, set the assembler to **NASM** and architecture mode to **x64 (64-bit)**.
3. Click **Build**, then start **Debug** and step through instructions with `F10` while inspecting registers and the **Memory** window.

## F. Reflection
Working on this assignment clarified how x86-64 instructions move bytes and 64-bit values between memory and CPU registers (`RAX`, `RBX`, `RCX`, `RDX`) as `RIP` advances. Stepping through `MOVZX`, `DIV`, and two's complement addition in SASM made low-level operand sizes and hardware state much easier to follow.

Configuring 64-bit mode, fixing syntax typos during editing, and verifying all result variables in the debugger were the main challenges. Unlike high-level languages that handle types and memory layout automatically, assembly requires explicit control over widths, registers, and memory addresses at every step.
