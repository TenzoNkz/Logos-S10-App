---
name: hardware-power-thermal-analysis
description: Use for Peltier/TEC selection, supply sizing, power-path design, converter/MOSFET analysis, wiring, thermal rejection, coolant and derating.
---
# Hardware Power and Thermal Analysis

## Objective
Produce electrical and thermal analysis from exact datasheets, explicit assumptions and measurable conditions.

## Procedure
1. Identify exact source, Peltier, driver, pump, fan, converter, connector, cable and protection parts.
2. Draw the complete power path and separate logic power from high-current branches.
3. Distinguish continuous ratings, transient ratings, current limits, derating and marketing claims.
4. Calculate Peltier input power and hot-side rejection load, including transferred heat plus electrical input and losses.
5. Check source, converter, fuse, connector, wire, copper, MOSFET, gate drive, inductor, interface and enclosure limits.
6. Consider switching losses, ripple, transients, voltage drop, EMI and ground returns.
7. Size hot-side rejection for worst-case load and ambient conditions.
8. Evaluate coolant flow, pressure drop, pump curves, radiator/fan capacity and fault states.
9. Include dew point, condensation, insulation, drainage and electronics separation.
10. State assumptions, uncertainty, measurements and design gates.

## Guardrails
Never infer continuous ratings from product titles or photos. Do not choose a driver from peak current alone. Do not guide unsafe mains-side modifications. No part is approved before exact identification and operating-envelope review.
