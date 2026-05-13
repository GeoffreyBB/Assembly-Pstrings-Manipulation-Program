# Assembly Pstrings Manipulation Program

A low-level string manipulation program written in x86-64 Assembly and C.  
The project implements custom operations on Pascal-style strings, called `Pstrings`, using AT&T Assembly syntax and C interoperability.

## Overview

This project was developed as part of a Computer Architecture assignment. It demonstrates how Assembly code can interact with C programs, manage memory manually, use stack frames, pass arguments through registers, and implement string operations at a low level.

A `Pstring` stores its length in the first byte, followed by the string characters.

## Features

- Calculate the length of a Pstring
- Compare two Pstrings
- Copy a substring from one Pstring to another
- Reverse a Pstring
- Work with user input through a C driver program
- Use Assembly functions called from C
- Demonstrate register usage, pointer arithmetic, and stack management

## Implemented Functions

| Function | Description |
|---|---|
| `pstrlen` | Returns the length of a Pstring |
| `pstrcmp` | Compares two Pstrings |
| `pstrijcpy` | Copies characters from index `i` to `j` from one Pstring into another |
| `pstrrev` | Reverses the characters of a Pstring |
| `run_func` / function selector | Selects and runs the requested Pstring operation |

## Technologies Used

- x86-64 Assembly
- AT&T syntax
- C
- GCC
- Makefile
- Linux

## Project Structure

```text
.
├── main.c
├── pstring.s
├── func_select.s
├── Makefile
└── README.md
