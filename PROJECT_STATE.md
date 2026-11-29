# Logos S10 — Project State

Last reconciled: 2026-11-29 (Asia/Jakarta)

## Current phase
**REPOSITORY QUALITY BASELINE / REQUIREMENTS DISCOVERY**

The repository now has navigation, canonical memory, three workspace prompts, copy-ready engineering templates, hardware/firmware records, nine engineering skills, an exact tracked-file inventory and documentation CI. Product requirements, electrical/thermal design, firmware architecture and physical test procedures remain to be developed.

## Owner-provided inputs
- Project: Logos S10, a Peltier-based watercooling system.
- Selected controller: ESP32-S3 DevKitC-1 N16R8, based on the supplied product image/title and explicit owner confirmation.
- Firmware flashing: owner performs manually using ArduinoDroid.

The product image/title and owner statement establish selection intent, not physical confirmation of module shield marking, exact manufacturer SKU or PCB revision.

## Verified repository/workspace state
- Canonical repository: TenzoNkz/Logos-S10-App, branch main.
- Three permanent workspaces: Diskusi, Eksekusi Code and Build App.
- Eksekusi Code owns all application and firmware source changes within an approved Code Work Package.
- Build App owns application build/QC/packaging and explicitly authorized app release tasks only.
- Firmware flashing and physical hardware operation remain owner-operated.
- Nine canonical engineering skills and nine byte-identical compatibility mirrors are maintained.
- Copy-ready WP, Build App, ADR, requirement, component, research and test templates are present.
- Tracked-file inventory is checked by CI against Git's tracked file set.
- Documentation Validation checks repository Markdown links, inventory consistency and unit tests only. It does not compile app/firmware or validate physical hardware.

## Verified manufacturer findings
- ESP32-S3-DevKitC-1 is a board family using ESP32-S3-WROOM-1, WROOM-1U or WROOM-2.
- Espressif's official DevKitC-1 ordering table includes N16R8V / WROOM-2-N16R8V; the WROOM-1 datasheet separately lists WROOM-1-N16R8.
- If WROOM-1-N16R8 is the exact module, its published variant is 16 MB Quad SPI Flash, 8 MB Octal SPI PSRAM and a -40 to +65 °C module ambient range.
- Applicable octal-memory configurations reserve GPIO35, GPIO36 and GPIO37 for internal memory communication.

## Not established
Exact physical module suffix and PCB revision; cooling target and heat load; Peltier model; supply and protection; pump, radiator, fans, coolant and sensors; GPIO assignments; firmware framework; control algorithm; companion application scope/framework; physical performance; electrical/thermal validation; safety certification.

## Next decision area
Continue requirements discovery. Confirm physical board markings when available and identify the cooling target, heat load and exact Peltier module before electrical sizing. Do not allocate GPIO or size the power stage from a generic product title.
