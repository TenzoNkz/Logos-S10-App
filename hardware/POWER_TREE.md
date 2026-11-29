# Power Distribution Tree — Design Record

## Status
NOT DESIGNED. No source voltage, load rating, protection device, conductor, connector or power topology is selected.

## Required topology record
| Node | Source | Nominal range | Continuous/peak load | Protection | Conversion | Evidence/status |
|---|---|---|---|---|---|---|
| PWR-IN | TBD | TBD | TBD | TBD | TBD | NOT DESIGNED |
| PWR-TEC | PWR-IN / TBD | TBD | TBD | TBD | TBD | NOT DESIGNED |
| PWR-PUMP | PWR-IN / TBD | TBD | TBD | TBD | TBD | NOT DESIGNED |
| PWR-FAN | PWR-IN / TBD | TBD | TBD | TBD | TBD | NOT DESIGNED |
| PWR-LOGIC | PWR-IN / TBD | TBD | TBD | TBD | TBD | NOT DESIGNED |
| PWR-SENSORS | PWR-LOGIC / TBD | TBD | TBD | TBD | TBD | NOT DESIGNED |

## Analysis requirements
- Draw the complete positive and return paths.
- Record connector, cable, fuse, PCB copper and converter ratings.
- Calculate worst-case source current and voltage drop.
- Distinguish logic and high-current load domains.
- Document common-reference, isolation, transient and EMI strategy.
- Check protection coordination and failure modes.

No current or voltage value may be filled from an unverified product title. See docs/POWER_THERMAL_DESIGN.md.
