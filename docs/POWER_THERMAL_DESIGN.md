# Power and Thermal Design — Engineering Constraints

## Status
The owner has selected CTRL-001 (ESP32-S3 DevKitC-1 N16R8) and TEC-001 (Peltier 12708 [12 V / 8 A]) for the intended DIY build. Their exact physical identities are not fully verified. The intended cooling target is now an owner-defined handphone using a WTC concept. No exact phone model, thermal workload, handset-contact plate/water block, coolant loop, PSU, Peltier driver/switch, fuse, wiring, connector, pump, heat exchanger, sensor, power topology, approved operating limit or numerical temperature target has been selected. The Peltier's stated 12 V / 8 A remains OWNER-REPORTED and must not be used for electrical sizing until its exact variant and manufacturer datasheet are matched.

## Handset cooling load and external interface

The owner-defined cooled object is a handphone. Its actual heat load and thermal limits depend on the exact phone model and operating workload; they are not inferred from the WTC label. Before sizing, establish the device model, case/accessory state, workload duration, ambient temperature/humidity, contact area, thermal interface and a safe measurable phone-temperature acceptance method.

The WTC concept is external cooling. A phone-contact cold plate/water block and sealed coolant loop are candidates for investigation only. Contact resistance, clamping pressure, surface flatness, case material and sensor placement can dominate the measured result. Coolant must not be allowed to contact the phone. Any cold surface below ambient dew point creates a condensation hazard; the operating envelope and mitigation must be established before choosing a setpoint.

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

## Owner-proposed USB-C EPR input and 12 V bus — NOT APPROVED

The owner proposes this input path:

`140 W USB-C charger (target 28 V / 5 A) → EPR-capable Type-C cable → PD EPR decoy/sink → 28 V DC → 300 W / 20 A CC/CV buck → 12 V bus`.

This is OWNER-PROPOSED only. Exact charger model, decoy/trigger SKU and EPR controller, cable identity, and buck board model are not yet known. The label “140 W” alone does not establish the 28 V / 5 A profile. USB PD 28 V / 5 A belongs to EPR and requires the correct EPR source/sink negotiation and EPR-capable cable.

### Source-limited current estimate

Using the owner's stated maximum input point:

- (P_{in}=28\,V\times5\,A=140\,W).
- At 86% efficiency, (P_{out}=120.4\,W), so (I_{out}=120.4\,W/12\,V=10.03\,A).
- At 95% efficiency, (P_{out}=133\,W), so (I_{out}=133\,W/12\,V=11.08\,A).

The 86% value is nominal efficiency in a reference sheet for a similar converter family; the 95% value is a seller's “up to” claim for the pictured module class. Exact-module efficiency and thermal behavior are NOT VERIFIED. A prudent preliminary budget is therefore about 10 A at 12 V, with 11.1 A only as an optimistic calculated ceiling under the stated assumptions. This is not a bench-verified continuous rating.

The converter class may be advertised as 15 A recommended / 20 A maximum / 300 W. That does not mean the proposed supply can provide those values: 15 A at 12 V is 180 W and 20 A at 12 V is 240 W, both above the 140 W source before conversion losses.

### Electrical and interface limits

- CV controls the 12 V voltage target; CC sets an output-current limit. It does not force an 8 A or 10 A load to draw that current.
- Similar module-family documentation describes the converter as non-isolated and states that a 3 V minimum input/output differential is needed. The proposed 28 V to 12 V conversion provides 16 V difference, but exact-board specifications remain pending. Treat the output return as potentially common with the input return.
- A similar reference sheet states that reverse-polarity protection is absent. Do not assume the owner's board has reverse-polarity, over-voltage or safe continuous short-circuit protection until verified.
- Cable, decoy contacts, screw terminals, PCB copper, input/output conductors and fuses must be sized from exact continuous and temperature-derated ratings.
- Total 12 V load current must include the Peltier, pump, fans and any other rail loads. Do not allocate the full calculated 10 A to the Peltier alone.
- The Peltier's owner-reported 12 V / 8 A label is not yet confirmed against the exact module datasheet. If it did draw 8 A at 12 V, that would consume 96 W and leave only about 24–37 W of calculated converter output for all other loads before further margin; this scenario is not a verified operating point.

References: [TI USB Type-C / USB PD EPR guide](https://www.ti.com/lit/eb/slyy228/slyy228.pdf); [pictured module class listing](https://store.easyware.id/produk/modul-step-down-dc-dc-300w-20a-buck-converter/); [similar converter reference sheet](https://www.mpja.com/download/36625ps.pdf).

## Thermal and fluid constraints
- Size hot-side heat rejection for the combined heat load, not just the cooled object.
- Validate flow rate, pressure drop, pump capability and heat-exchanger performance from actual curves.
- Consider startup, blocked flow, air pockets, leakage and loss of prime.
- Consider fan stall, radiator obstruction, dust and degraded airflow.
- Assess dew point and condensation at cold surfaces, tubing, fittings and nearby electronics.
- Define shutdown/recovery behavior for loss of flow and over-temperature.

## Design approval gate
No actuator driver or supply selection is approved until exact load part numbers, operating points, worst-case thermal conditions and independent protection are documented.
