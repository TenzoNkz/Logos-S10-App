---
name: hardware-power-thermal-analysis
description: Use for Peltier/TEC selection, power-source sizing, power-path design, converters, MOSFETs, wiring, thermal rejection, coolant sizing and derating.
---

# Hardware Power and Thermal Analysis

## Objective
Produce engineering-grade electrical and thermal analysis from exact datasheets, explicit assumptions and measurable conditions.

## Required topology
Draw the complete source-to-load and return path:
- Supply/source and its operating envelope.
- Input connector, cable and polarity/transient protection.
- Fuse/current limiting and branch distribution.
- DC converters and logic rail.
- Peltier switch, gate driver and output wiring.
- Pump and fan supply/driver branches.
- Controller and sensor power domain.
- Ground return, isolation and measurement references.

## Electrical analysis
For each exact component, distinguish continuous rating, transient/peak rating, current limit, temperature derating and marketing claims. Calculate:
- Pout = Vout × Iout.
- Pin ≈ Pout / efficiency, with the efficiency assumption stated.
- Input current ≈ total input power / source voltage.
- Wire/connector/PCB voltage drop and I²R heating.
- Fuse coordination, MOSFET conduction/switching loss and converter thermal margin.

Review MOSFET RDS(on) at actual gate voltage, SOA, gate charge, switching frequency, heat sinking and driver capability. Check converter current limit, inductor saturation, ripple, compensation, transient response and cooling.

## Peltier and thermal analysis
- Distinguish Qmax, ΔTmax, Imax, Vmax and the actual operating point.
- Include pumped heat and electrical input in hot-side heat rejection.
- Account for heatsink/radiator thermal resistance, airflow, coolant flow and ambient conditions.
- Check thermal interface, clamping pressure, insulation and sensor location.
- Evaluate pump curves, pressure drop, radiator/fan curves, air locks and blocked-flow behavior.
- Calculate ambient dew point and plan condensation management for cold surfaces and electronics.

## Required output
- System block and power-domain diagram.
- Exact part numbers and datasheet citations.
- Calculations with units and explicit assumptions.
- Continuous/peak/derated current and thermal margins.
- Failure modes, protection strategy and measurements required before approval.

## Guardrails
Never infer continuous ratings from a title/photo. Do not select a driver from peak current alone. Do not guide unsafe mains-side modifications. No component is approved without exact identification and operating-envelope review.
