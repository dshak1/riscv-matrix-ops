# RISC-V Matrix Operations[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/6A4h-k2n)


A comprehensive implementation of matrix and vector operations in RISC-V assembly language, including support for both dense and sparse matrices.

## Overview

This project implements fundamental linear algebra operations at the assembly level, demonstrating low-level understanding of computer architecture, memory management, and algorithm optimization. The implementation handles both dense matrix operations and sparse matrix operations using the Coordinate (COO) format.

## Features

Dense Matrix Operations:
- Vector dot product with stride support
- Matrix-vector multiplication (GEMV)
- Binary file I/O for dense matrices

Sparse Matrix Operations:
- Sparse dot product (sparse vector with dense vector)
- Sparse matrix-vector multiplication (SpMV)
- COO format file I/O

## Technologies

RISC-V Assembly - Low-level implementation language
Venus RISC-V Simulator - Testing and execution environment
Python - Test automation and validation
Binary File Format - Efficient data storage and retrieval

## Project Structure

Core assembly files implement the mathematical operations (dot.s, sdot.s, gemv.s, spmv.s). File I/O operations are handled by read_bin.s and read_coo.s. Test infrastructure includes automated test drivers (driver_gemv.py, driver_spmv.py) and reference outputs for validation.

## Test Data

The project includes multiple test datasets ranging from simple test cases to MNIST dataset examples. Each test validates correctness through trace comparison against reference outputs.

## Implementation Details

All operations are implemented in pure RISC-V assembly with manual memory management using malloc. The sparse matrix implementation uses the COO (Coordinate) format for memory efficiency. File I/O operations handle binary format with proper error checking and validation.

## Usage

Run tests using the provided shell script (run.sh) which executes both dense and sparse matrix test suites. Individual tests can be run using the Venus simulator with specific test files and input data.
