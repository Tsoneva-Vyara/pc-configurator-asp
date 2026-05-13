# PC Configurator Using Answer Set Programming (ASP)

This project implements a complete PC‑building optimization system using Answer Set Programming (ASP) and Clingo, combined with Python for data preprocessing. It generates valid computer builds under strict hardware‑compatibility constraints and optimizes them according to business or user‑defined preferences. It was developed as part of the Business Case Group Work.

---

## Overview

The system automatically constructs valid PC configurations based on:
- Budget limits
- Performance goals
- Brand preferences
- Existing components
- Energy‑efficiency requirements


It uses:
- Clingo to solve the configuration problem
- Jupyter Notebook to run the Clingo experiments and document results

The approach models the PC‑building task as a resource assignment and scheduling problem under constraints, solved optimally using ASP.

---

## Repository Structure

data/
    ds_project_data.json        → full dataset used to generate ASP facts
    Test.lp                     → small test dataset for debugging
    project_proposal.pdf        → business case documentation

asp/
    PartsDB_data.lp             → auto-generated ASP facts
    PartsDB_HC.lp               → hard constraints (compatibility rules)
    PartsDB_SC1.lp              → scenario: minimize cost
    PartsDB_SC2.lp              → scenario: brand preference
    PartsDB_SC3.lp              → scenario: build around a component
    PartsDB_SC4.lp              → scenario: minimize energy consumption

notebooks/
    pc_configurator.ipynb     → main notebook running Clingo experiments

README.md

---

## Problem Description

The PC configuration task is modeled as a constraint satisfaction and optimization problem.

The system must select:
- exactly one CPU
- exactly one GPU
- exactly one motherboard
- exactly one PSU
- exactly one case
- exactly one SSD
- RAM in quantities of 1, 2, or 4 units depending on motherboard slots

### Hard Constraints (must never be violated)

- CPU socket must match motherboard socket
- RAM type must match motherboard RAM type
- SSD PCIe generation must be ≤ motherboard PCIe generation
- Case form factor must fit motherboard size
- PSU wattage must satisfy:
PSU ≥ CPU TDP + GPU TDP + 100W reserve
- Total RAM sticks ≤ motherboard RAM slots

These rules ensure that every returned configuration is physically buildable.

---

## ASP Representation

### Facts

Generated automatically from ds_project_data.json:

cpu(ID, Name, Socket, TDP, Price, Brand).
motherboard(ID, Name, Socket, RAMType, Size, RAMSlots, Price, Brand, SSDGen).
ram(ID, Name, Type, Brand, Sticks, Price).
gpu(ID, Name, Brand, TDP, Price).
psu(ID, Name, Brand, Watts, Price).
pc_case(ID, Name, Brand, FormFactor, Price).
ssd(ID, Name, Brand, CapacityGB, PCIeGen, Price).

### Hard Constraints

Defined in asp/PartsDB_HC.lp and enforce:
- compatibility
- power requirements
- physical fit
- RAM slot limits

### Soft Constraints (Optimization)

Each scenario is encoded separately:

File:	        Optimization Goal:
PartsDB_SC1.lp	Minimize total cost
PartsDB_SC2.lp	Prefer Intel CPU / NVIDIA GPU
PartsDB_SC3.lp	Build around a specific CPU
PartsDB_SC4.lp	Minimize energy consumption

Soft constraints do not eliminate solutions — they rank them.

---

## Running the Project

1. Run Clingo with a scenario

Example: minimize cost:
clingo asp/PartsDB_data.lp asp/PartsDB_HC.lp asp/PartsDB_SC1.lp

2. Use the Jupyter Notebook

Open:
notebooks/business_scenario.ipynb

The notebook:
- Loads the dataset
- Generates ASP facts
- Runs Clingo
- Displays solutions
- Documents the logic

---

## Reusing the Code for New Datasets

To adapt the system to new hardware data:
1. Replace data/ds_project_data.json
2. Regenerate the ASP facts
3. Keep all ASP logic files unchanged
4. Optionally add new scenario files in asp/

The system is fully modular and reusable for any PC configuration or similar combinatorial optimization problem.

---

## Documentation

The full business case and methodology are described in:
data/project_proposal.pdf

---

## Authors

- Vyara Tsoneva
- Yuliia Drevnytska
- Danylo Yurystovskyi