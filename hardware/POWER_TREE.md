# Power Distribution Tree — Design Record

## Status

OWNER-PROPOSED POWER PATH — NOT APPROVED. The owner has proposed a 140 W USB-C charger, 28 V / 5 A output through a Type-C PD decoy, then a 300 W / 20 A CC/CV buck converter set to 12 V. Exact charger, decoy, cable and converter identities are not verified. No fuse, wiring, connector, branch distribution or protection design is selected.

## Owner-proposed path

`USB-C PD EPR charger (140 W claim; target 28 V / 5 A)`
→ `EPR-capable USB-C cable`
→ `USB-C PD EPR sink / decoy requesting 28 V / 5 A`
→ `28 V DC decoy output`
→ `CC/CV buck converter (photo/listing class: 300 W / 20 A)`
→ `12 V regulated bus (owner-proposed CV setpoint)`
→ `future protected load branches (not yet allocated)`

This is a proposal record, not a wiring instruction or an approval to energize. A 28 V / 5 A USB-C contract is a USB PD 3.1 Extended Power Range (EPR) operating point. The source, sink/decoy and cable must support EPR and complete the required negotiation. An ordinary USB-C cable or a generic trigger board must not be assumed compatible.

## Provisional power budget

Input ceiling, based only on the owner's stated charger output:

- (P_{in}=28\,V\times5\,A=140\,W).
- At an illustrative 86% conversion efficiency: (P_{out}=120.4\,W), (I_{12V}=10.03\,A).
- At the seller's “up to 95%” efficiency claim: (P_{out}=133\,W), (I_{12V}=11.08\,A).
- Thus the calculated output range is approximately **10.0–11.1 A at 12 V**, before real cable/connector losses, charger derating, converter temperature derating and measurement uncertainty.

The 86% figure is a nominal efficiency stated in a reference datasheet for a similar 300 W buck module family; the 95% figure is the marketplace/product-page maximum claim for the pictured class. Neither is verified for the exact physical board. This range is a calculation, not a guaranteed continuous rating or a measured result. Do not design around 11.1 A without bench evidence.

A 15 A output at 12 V is 180 W, and 20 A is 240 W. Both exceed the proposed 140 W input even before conversion loss. The buck's “15 A normal / 20 A maximum / 300 W” labels therefore do not define the output capability of this complete supply chain.

A matching reference document for this buck family states a minimum 3 V input/output differential. The proposed 28 V to 12 V conversion has 16 V difference and is within that stated condition, but the exact board's own datasheet must be obtained before approval.

## Provisional node table

| Node | Source | Proposed nominal value | Current / power envelope | Protection / conversion | Evidence / status |
|---|---|---|---|---|---|
| PWR-IN | USB-C charger | 28 V / 5 A EPR; 140 W claim | Up to 140 W only if the charger advertises and accepts this EPR contract | EPR source and correctly rated cable required | OWNER-PROPOSED; exact charger and cable NOT VERIFIED |
| PWR-DEC | USB-C PD decoy output | 28 V DC target | Must not exceed the negotiated source contract | EPR-capable sink/decoy must request and maintain the EPR contract | OWNER-PROPOSED; exact decoy NOT VERIFIED |
| PWR-BUCK | Decoy DC output | 28 V input → 12 V output | Calculated 10.0–11.1 A at 12 V for 86–95% assumed efficiency; not measured | CC/CV buck; exact current/thermal derating and protection unknown | OWNER-PROPOSED; exact board identity NOT VERIFIED |
| PWR-12V | Buck output | 12 V CV target | Source-limited; total load current must fit measured converter capability | Branch fuses, distribution and return wiring TBD | OWNER-PROPOSED; NOT APPROVED |
| PWR-TEC | PWR-12V / TBD | Intended Peltier branch | Peltier 12708 [12 V / 8 A] is owner-selected by label only; exact operating current is unverified | Independent switch/driver and protection TBD | NOT DESIGNED |
| PWR-PUMP | PWR-12V / TBD | TBD | TBD | TBD | NOT DESIGNED |
| PWR-FAN | PWR-12V / TBD | TBD | TBD | TBD | NOT DESIGNED |
| PWR-LOGIC | TBD | TBD | TBD | Regulated logic supply and branch protection TBD | NOT DESIGNED |
| PWR-SENSORS | PWR-LOGIC / TBD | TBD | TBD | TBD | NOT DESIGNED |

## Material design caveats

- The pictured converter is described as CC/CV. CV sets output voltage; CC limits available output current. It does not force the load to draw the CC setting.
- Similar module-family documentation describes a non-isolated buck. Treat the input and output return as potentially common; do not assume galvanic isolation until the exact board is verified.
- A similar module datasheet states it is not reverse-polarity protected. The exact board's protection must be verified; external polarity protection and coordinated fusing remain unselected.
- The seller's short-circuit-protection claim is not proof of safe continuous short-circuit operation, over-voltage protection, thermal shutdown or reverse-polarity protection.
- No pump, fan, Peltier driver, controller regulator, branch fuse, conductor, connector, switch or enclosure rating is allocated.
- Do not connect the phone, Peltier or other load while the decoy and buck output contracts remain unverified.

## Required evidence before approval

1. Exact charger manufacturer/model and official output PDO table proving 28 V / 5 A EPR support.
2. Exact decoy/PD sink model, controller/firmware and documented 28 V / 5 A EPR support.
3. Exact USB-C cable identity and EPR capability.
4. Exact buck board manufacturer/part number or clear front/back markings plus matching technical documentation.
5. Verified DC polarity, input/output voltage range, continuous current and thermal derating for every stage.
6. Protection design: input and branch fuses, reverse polarity, overcurrent, output overvoltage, emergency isolation, wiring and connector ratings.
7. Controlled bench test evidence using suitable current-limited equipment and calibrated voltage/current/temperature measurements.

## References

- [Texas Instruments — An Engineer's Guide to USB Type-C, EPR section](https://www.ti.com/lit/eb/slyy228/slyy228.pdf): describes 28 V / 5 A EPR, EPR cable requirements and EPR contract negotiation.
- [EasyWare — 300 W / 20 A CC/CV buck listing](https://store.easyware.id/produk/modul-step-down-dc-dc-300w-20a-buck-converter/): marketplace/vendor listing for a similar pictured module class; states 6–40 V input, 1.2–36 V output, 20 A maximum, 15 A recommended and efficiency up to 95%.
- [MPJA — 36625-PS 300 W buck reference sheet](https://www.mpja.com/download/36625ps.pdf): similar 6–40 V to 1.2–36 V module family; states 15 A rated / 20 A maximum, 300 W maximum, 96% maximum and 86% nominal efficiency. It is not verified as the exact owner's board.

## Analysis requirements

- Draw the complete positive and return paths.
- Record connector, cable, fuse, PCB copper and converter ratings.
- Calculate worst-case source current and voltage drop.
- Distinguish logic and high-current load domains.
- Document common-reference, isolation, transient and EMI strategy.
- Check protection coordination and failure modes.

No current or voltage value may be promoted from this provisional estimate to an approved rating without exact component identity and measured evidence.

## Owner-supplied downstream modules and 12 V load envelope — 2026-11-30

The owner has listed one Peltier, two 12 V fans, three MP2315 buck modules, one ACS712 20 A module, three D4184 MOSFET switch modules, two TFT displays and RGB LEDs (count/type TBD). These are owner-reported planned quantities, not a verified load schedule.

| Planned item | Qty | Candidate supply domain / role | Current or power budget | Evidence / constraint |
|---|---:|---|---|---|
| TEC-001 Peltier 12708 | 1 | Proposed 12 V branch via a separately protected switch/driver | Conditional arithmetic only: 12 V × 8 A = 96 W if the owner-reported operating point is confirmed | Exact Peltier variant/current remains unverified; no driver or branch protection selected |
| FAN-001 12 V fan | 2 | Proposed 12 V fan branch | Unknown; obtain each fan's running and startup current | No exact fan model/datasheet |
| REG-002 MP2315 module | 3 | Candidate downstream conversion from the 12 V bus to lower-voltage rails | MP2315 IC supports up to 3 A continuous output per chip, but input current depends on each rail's output power/efficiency; module-board thermal rating unknown | IC input limit 24 V maximum; 28 V EPR is prohibited at its input |
| SNS-002 ACS712 “20A” | 1 | Measurement signal only; its current path placement is not assigned | Does not define or limit load current | Sensor is not a power switch or branch protection; safe analog interface to MCU remains TBD |
| SW-001 D4184 MOSFET module | 3 | Candidate DC load switching modules; no load allocation approved | Board-level current and thermal limits unknown | Verify exact device, gate drive, heat dissipation, screw terminals and trigger logic |
| DISP-001 2.8-inch TFT | 1 | Logic/display supply domain TBD | Display/backlight/touch current unknown | Board voltage and touch controller unverified |
| DISP-002 1.8-inch TFT | 1 | Logic/display supply domain TBD | Display/backlight/SD current unknown | Board voltage and exact driver variant unverified |
| LED-001 RGB LED | TBD | Logic/indicator branch TBD | Count, type and current unknown | No LED part or driver selected |

If the Peltier actually draws 8 A at 12 V, it would consume 96 W of the 120.4–133 W calculated converter-output scenario, leaving only 24.4–37 W (about 2.0–3.1 A at 12 V) before fan loads, MP2315 conversion losses, display/LED loads, wiring losses, transients and design margin. This is not an available guaranteed reserve; the Peltier operating point itself is not datasheet-verified.

### MP2315 placement rule

MP2315 is a 4.5–24 V input buck IC. Do not connect REG-002 modules to the proposed 28 V EPR decoy output. If retained, their input must come from a separately verified rail within the module's own input range (the proposed 12 V bus is inside the IC range), and the module output current must be thermally derated from the actual board. Three modules must not be paralleled or treated as one 9 A supply without a designed current-sharing topology.

### Power-budget closure still blocked

No branch current, fuse, wire gauge, connector, output setpoint, MOSFET assignment, sensor location, power return, or total system load is approved by the parts list. Close the 12 V load budget only after exact Peltier, fan, pump, display, LED and regulator module data are known.
