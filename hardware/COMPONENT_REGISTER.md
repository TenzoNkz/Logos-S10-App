# Hardware Component Register

This register distinguishes owner-selected DIY build intent from verified identity and design approval. An OWNER-SELECTED item belongs in the intended bill of materials, but its exact manufacturer SKU, variant, ratings and matching datasheet must be verified before electrical/thermal sizing or implementation.

| Component ID | Function | Manufacturer | Exact part number/marking | Key ratings | Datasheet | Qty | Status |
|---|---|---|---|---|---|---:|---|
| CTRL-001 | MCU development board | Espressif / board vendor TBD | ESP32-S3 DevKitC-1 N16R8 — owner-selected; exact module suffix and PCB revision pending | Board identity and applicable memory/pin restrictions pending physical confirmation | [Hardware baseline](../docs/HARDWARE_BASELINE.md) | 1 | OWNER-SELECTED / IDENTITY PROVISIONAL |
| TEC-001 | Thermoelectric Peltier module | TBD — manufacturer/supplier not identified | 12708 [12 V / 8 A] — owner-reported designation; likely TEC1-12708 family, exact variant not verified | 12 V / 8 A owner-reported only; no rating is datasheet-verified for the physical unit | Comparison only: [Thermonamic TEC1-12708 datasheet](https://www.thermonamic.com.cn/TEC1-12708-English%2020220521.pdf); [HB TEC1-12708 datasheet](https://www.hebeiltd.com.cn/peltier.datasheet/TEC1-12708.pdf) | TBD | OWNER-SELECTED / IDENTITY AND DATASHEET MATCH PENDING |
| IFC-001 | Handset-to-coolant thermal interface | TBD | External phone-contact cold plate / water block — concept only; exact design and part not selected | Contact area, thermal resistance, clamping pressure and material TBD | TBD | 1 | OWNER-DEFINED CONCEPT / NOT SELECTED |
| PSU-001 | Main power source | TBD | USB-C charger; owner proposes 140 W with 28 V / 5 A output | 28 V / 5 A is 140 W only under a supported USB PD EPR contract | Official charger datasheet TBD | 1 | OWNER-PROPOSED / IDENTITY NOT VERIFIED |
| PD-001 | USB-C PD EPR sink / decoy | TBD | Type-C PD decoy/trigger; owner says it can request 28 V / 5 A | Exact EPR capability, PD controller and current rating NOT VERIFIED | TBD | 1 | OWNER-PROPOSED / IDENTITY NOT VERIFIED |
| CBL-001 | USB-C supply cable | TBD | USB-C cable between charger and decoy; EPR-capable cable required for 28 V / 5 A | Cable identity, EPR marking and current/voltage ratings TBD | TBD | 1 | REQUIRED BY PROPOSED PATH / NOT IDENTIFIED |
| REG-001 | Main DC/DC conversion | TBD | CC/CV buck converter shown in owner image; seller description: 6–40 V input, 1.2–36 V output, 300 W, 20 A maximum, 15 A normal/recommended; owner proposes 12 V CV | Output is source-limited by proposed 140 W supply; calculated 10.0–11.1 A at 12 V for 86–95% efficiency assumptions; exact continuous rating and thermal derating NOT VERIFIED | No exact manufacturer datasheet matched | 1 | OWNER-PROPOSED / IDENTITY NOT VERIFIED |
| DRV-001 | Peltier driver stage | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| PMP-001 | Coolant pump | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| HX-001 | Hot-side heat exchanger | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| FAN-001 | Cooling fan(s) | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| SNS-001 | Temperature sensor(s) | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| FLW-001 | Flow sensing/interlock | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |
| PRV-001 | Independent electrical/thermal protection | TBD | TBD | TBD | TBD | TBD | NOT SELECTED |

## Record rules
- Use the full manufacturer marking including suffix and revision.
- Separate continuous, peak and thermally derated ratings.
- Link the exact datasheet revision and relevant page/section.
- Record procurement/inspection status separately from design approval.
- Do not use marketplace copy as a substitute for a manufacturer datasheet.


## Owner-selected DIY hardware

### CTRL-001 — ESP32-S3 DevKitC-1 N16R8
- Owner decision: selected as the project controller.
- Evidence class: OWNER-REPORTED.
- Board family/name is recorded, but the exact module shield suffix, manufacturer SKU, board vendor and PCB revision remain NOT VERIFIED.
- Physical acceptance evidence: legible module shield marking and clear photographs of both PCB sides.
- Do not allocate GPIO until the exact module and PCB revision are confirmed.

### TEC-001 — Peltier 12708 [12 V / 8 A]
- Owner decision: selected as the Peltier module for the DIY build.
- Evidence class: OWNER-REPORTED.
- The designation is recorded exactly as supplied by the owner. `TEC1-12708` is a likely family-level expansion for research only; it is not yet confirmed as the complete physical marking or manufacturer SKU.
- Manufacturer, supplier, ordering suffix, dimensions, wire gauge, quantity, procurement state and matching datasheet remain TBD / NOT VERIFIED.
- The stated 12 V / 8 A is not yet a verified continuous rating, maximum limit or confirmed operating point for the physical module.
- Comparison references show why the generic model label is insufficient: Thermonamic's own TEC1-12708 sheet reports Imax 8.2 A and Umax 16.2 V at Th=27 °C, with Qcmax 81.7 W at ΔT=0 °C and ±10% tolerance; an HB TEC1-12708 sheet reports a different set of values (including Imax 8.5 A and Vmax 15.4 V at Th=25 °C). These figures describe those suppliers' variants and test conditions, not the owner's unit.
- Reference documents: [Thermonamic TEC1-12708 datasheet](https://www.thermonamic.com.cn/TEC1-12708-English%2020220521.pdf) and [HB TEC1-12708 datasheet](https://www.hebeiltd.com.cn/peltier.datasheet/TEC1-12708.pdf). Neither is designated applicable to the owner's part until identity is matched.

## Owner-defined cooling target — handset WTC

- The cooled object is a handphone; the owner specified a WTC (Water Cooling) concept.
- IFC-001 is a placeholder identity for the external handset-to-coolant thermal interface category, not a selected part or approved design.
- Exact handset model, case/accessory state, contact surface, cold plate/water block, coolant loop and thermal-interface details remain TBD.
- Keep coolant contained in a sealed, isolated circuit; do not allow coolant to touch the phone. Condensation and leakage must be assessed against the actual operating envelope.

## DIY BOM approval rule

- OWNER-SELECTED means the owner intends to use the item; it does not mean the item is fully identified, electrically/thermally approved, purchased, inspected or tested.
- DATASHEET-VERIFIED may be applied only after the exact physical/product marking and relevant manufacturer document are matched.
- Do not select the PSU, Peltier switching stage, fuse, wiring, connectors, heat sink/radiator, cold plate or thermal interface from the generic `12708 [12 V / 8 A]` title alone.
- All other component rows remain NOT SELECTED until the owner chooses them and their exact identity is recorded.


## Owner-proposed power input and conversion path — 2026-11-29

- Proposed chain: USB-C charger (140 W, target 28 V / 5 A) → EPR-capable USB-C cable → USB-C PD EPR sink/decoy → 28 V DC output → CC/CV buck converter → 12 V output bus.
- Evidence class: OWNER-PROPOSED. Exact charger make/model, decoy SKU/controller, cable identity/EPR marking and buck manufacturer/part number have not been supplied or verified.
- USB PD 28 V / 5 A is an EPR operating point; it requires an EPR-capable source, sink/decoy and cable with successful negotiation. A generic “140 W” label is not proof of a 28 V / 5 A contract.
- The pictured buck listing claims 300 W / 20 A, with 15 A as normal/recommended and up to 95% efficiency. A similar reference datasheet states 86% nominal efficiency; neither efficiency value has been measured on the owner's exact board.
- The 12 V bus estimate is approximately 10.0–11.1 A from a 140 W input at 86–95% efficiency. This is a calculation only, not a guaranteed continuous output. The buck's own 15 A / 20 A label does not override the 140 W source limit.
- Do not promote these entries to OWNER-SELECTED / DATASHEET-VERIFIED or approve their use until exact part identity, ratings, protection, cable/connector suitability and controlled validation are established.
