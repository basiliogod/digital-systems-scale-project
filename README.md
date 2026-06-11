# Digital Scale - Digital Systems Project

This repository contains the hardware architecture and implementation of a **Digital Scale** developed during the Digital Systems course at the **University of Madeira** (2023/2024).

The system was designed and simulated using **Xilinx ISE Project Navigator**, combining **Verilog HDL** descriptions with gate-level **schematic entry**.

## Project Specifications & Features

The project was split into two development phases:
- **Phase 1:** Core scale mechanism with a custom **TARE (offset calibration) system** dynamically calculated based on student IDs, and weight/price outputs converted to **BCD (Binary-Coded Decimal)** format.
- **Phase 2:** Integration of a camera module simulating the recognition of regional fruits (Banana, Passion Fruit, Tangerine). It handles custom price computation and adds a dynamic tax percentage based on structural arithmetic constraints.

### Fruit Specifications (Phase 2):
- **Passion Fruit (00):** 150 cents/kg
- **Banana (01):** 100 cents/kg
- **Tangerine (10):** 200 cents/kg
- Max crate weight: 2000g (units of 500g).

## Architecture & Main Modules

The system links several digital modules together:
1. **`balance_subtractor`**: Deducts the custom TARE value from the raw input weight.
2. **`ArmazenamentoPrecos`**: A look-up table mapping product IDs to their respective per-kg prices.
3. **`multiplicacao`**: Multiplies the net weight by the product price to get the base total.
4. **`AdicionaTaxa`**: Applies a 15% fee to the total price.
5. **`bin2bcd`**: Converts 16-bit binary integers directly into BCD format for displaying the results in Euros and Kilograms.
6. **`bin2bcd_18`**: An expanded 18-bit converter that utilizes the **Double Dabble (shift-and-add-3) algorithm** to transform the final computed price (including tax) into a 22-bit BCD representation for multi-digit display outputs.

### Final Circuit Schematic
![Final Circuit](images/esquema.png)

## Simulation & Results

The system behavior was validated via behavioral simulation. Below is a waveform sample demonstrating a multi-fruit basket calculation (Banana + Passion Fruit at 500g each), correctly outputting the total price with and without taxes in BCD format.

![Simulation Waveform](images/simulacao.png)

## Authors
- Guilherme Camacho Basílio
- Tiago Oliveira Freitas