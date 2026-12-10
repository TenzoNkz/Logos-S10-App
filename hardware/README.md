# Hardware Workspace

This directory owns LOGOS physical component and interface records. The current owner-selected logical wiring baseline is [WIRING_FINAL_BASELINE.md](WIRING_FINAL_BASELINE.md); it consolidates the live pin map and power-routing decisions while preserving all physical-verification and energization gates.

| Canonical path | Purpose |
|---|---|
| `WIRING_FINAL_BASELINE.md` | Consolidated current owner-selected wiring baseline and verification gates |
| `components/COMPONENT_REGISTER.md` | Exact part identity, rating, datasheet and inspection evidence |
| `pinout/PINOUT_REGISTER.md` | GPIO/peripheral allocation after exact board verification |
| `power/POWER_TREE.md` | Source-to-load rails, protection and distribution design |

Record manufacturer and part number, revision, limits and evidence class. Owner-selected product names and marketplace descriptions are not datasheet verification. No component rating, pinout, power rail or operating point is approved by a file's presence alone.