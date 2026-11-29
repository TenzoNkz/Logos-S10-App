# Power and Thermal Design — Engineering Constraints

## Status
The owner has selected CTRL-001 (ESP32-S3 DevKitC-1 N16R8) and TEC-001 (Peltier 12708 [12 V / 8 A]) for the intended DIY build. Their exact physical identities are not fully verified. No PSU, Peltier driver/switch, fuse, wiring, connector, pump, heat exchanger, sensor, power topology, approved operating limit or thermal target has been selected. The Peltier's stated 12 V / 8 A remains OWNER-REPORTED and must not be used for electrical sizing until its exact variant and manufacturer datasheet are matched.

## Peltier heat balance
The hot side must reject the heat pumped from the cold side plus the electrical input power dissipated by the module and associated losses.

Determine:
- Required cooling load and transient peak.
- Peltier electrical input at the operating point.
- Hot-side heat-rejection load.
- Heat-sink/radiator thermal resistance and airflow or coolant conditions.
- Thermal-interface material, contact area and clamping pressure.
- Cold-side insulation and condensation management.
- Sensor locations and thermal lag.

A module's maximum delta-T or maximum-current marketing figure is not a system-level cooling-capacity guarantee.

## Electrical power path
Document the complete path from source to each load:
1. Source and operating envelope.
2. Input connector, cable and polarity protection.
3. Fuse/current protection and branch distribution.
4. DC conversion if required.
5. Peltier switching stage and gate drive.
6. Pump and fan driver branches.
7. Logic regulator and controller supply.
8. Return-current paths, common reference and any isolation boundary.

For every stage, record continuous rating, transient rating, temperature derating, protection behavior and measurement evidence. Marketplace current ratings are not proof of continuous capability.

## Required calculations
For each branch:
- Pout = Vout × Iout.
- Pin ≈ Pout / efficiency, with efficiency assumption stated.
- Input current ≈ total input power / source voltage.
- Check conductor, connector, PCB copper, fuse, MOSFET, inductor and thermal margins against exact datasheets and use conditions.

Check ripple, switching losses, transient response, thermal dissipation, wiring drop and fault current. Do not choose PWM frequency or switching topology before the load and driver constraints are known.

## Thermal and fluid constraints
- Size hot-side heat rejection for the combined heat load, not just the cooled object.
- Validate flow rate, pressure drop, pump capability and heat-exchanger performance from actual curves.
- Consider startup, blocked flow, air pockets, leakage and loss of prime.
- Consider fan stall, radiator obstruction, dust and degraded airflow.
- Assess dew point and condensation at cold surfaces, tubing, fittings and nearby electronics.
- Define shutdown/recovery behavior for loss of flow and over-temperature.

## Design approval gate
No actuator driver or supply selection is approved until exact load part numbers, operating points, worst-case thermal conditions and independent protection are documented.
