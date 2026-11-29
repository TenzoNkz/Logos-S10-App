# Safety and Risk Register

This register is a design control, not a certification or a claim that the prototype is safe.

## Mandatory safety principles
1. Peltier, pump and fan loads are not driven directly by ESP32 GPIO pins or logic rails.
2. Peltier output defaults disabled during boot, reset, brownout, watchdog recovery and untrusted sensor state.
3. The hot side must have a validated heat-rejection path before Peltier operation.
4. Required coolant circulation and airflow conditions must be proven by suitable sensing/interlocks before high-power operation.
5. Safety-critical overcurrent and over-temperature protection must not depend solely on firmware.
6. Assess condensation wherever a surface can be colder than ambient dew point.
7. A sensor fault, stale reading, impossible rate of change or disconnected sensor is a fault, not a valid temperature.
8. Enclosures, connectors, wiring and PCB placement must account for coolant leakage and condensation.

## Initial risk register
| ID | Hazard / failure | Consequence | Mitigation direction | Status |
|---|---|---|---|---|
| RISK-001 | Hot-side heat rejection insufficient | Overheating or cooling collapse | Size heat sink/radiator for full load; independent thermal cutoff | OPEN |
| RISK-002 | Pump stopped or flow blocked | Local thermal runaway or poor heat transfer | Flow proof, fault detection and Peltier shutdown | OPEN |
| RISK-003 | Fan failure or airflow obstruction | Hot-side temperature rise | Feedback or temperature detection; independent cutoff | OPEN |
| RISK-004 | Condensation on cold surfaces/electronics | Corrosion, leakage current or short circuit | Dew-point assessment, insulation, drainage and separation | OPEN |
| RISK-005 | Peltier branch overcurrent/short | Wiring, PCB or driver overheating | Correct fuse, source limit, conductor and driver sizing | OPEN |
| RISK-006 | Invalid/detached temperature sensor | Unsafe control decision | Range/rate checks, fault state and hardware cutoff | OPEN |
| RISK-007 | MCU reset or firmware hang | Actuator left unsafe | Hardware default-off, watchdog and fail-safe driver | OPEN |
| RISK-008 | Coolant leak near powered electronics | Short, corrosion or other electrical fault | Physical separation, leak path and protected enclosure | OPEN |
| RISK-009 | Incorrect board/module pin assumption | Boot failure, memory conflict or unintended output | Physical identification and pin/strap/memory audit | OPEN |
| RISK-010 | Connector/wire undersized | Excessive voltage drop and local heating | Datasheet-based current and temperature derating | OPEN |
| RISK-011 | Coolant leakage or condensation at the handset interface | Phone damage, corrosion or electrical fault near ports/seams/accessories | Keep coolant in a sealed isolated loop; assess dew point; provide physical separation, leak containment/detection and a defined abort response; validate the assembled interface before attaching it to the phone | OPEN |
| RISK-012 | USB-C EPR source, cable or decoy does not support or correctly negotiate 28 V / 5 A | No power contract, unexpected fallback/derating, connector/cable overstress or incorrect DC input assumptions | Match exact charger output PDOs, EPR-capable sink/decoy and EPR-rated cable; verify negotiated voltage/current and connector temperature under controlled conditions before connecting the buck | OPEN |
| RISK-013 | Buck converter is overloaded, overheated, misadjusted or connected with incorrect polarity; isolation/protection is assumed but absent | Output collapse, component damage, wiring/connector heating or hazardous fault current | Verify exact board identity and protections; design input/branch fuses, reverse-polarity and output protection, thermal monitoring and de-energized polarity checks; validate with a suitable controlled load before real loads | OPEN |
| RISK-014 | 28 V USB-C EPR rail is connected to an MP2315-based auxiliary buck module | MP2315 IC input exceeds its 24 V maximum; module may fail or overheat | Keep MP2315 input isolated from 28 V EPR; use only a verified lower-voltage source within the exact module rating; verify polarity and input voltage before any controlled bench validation | OPEN |
| RISK-015 | ACS712 5 V analog output is connected directly to an ESP32-S3 ADC/GPIO | Output can exceed the MCU's 3.6 V absolute maximum or ADC measurable range, causing inaccurate readings or permanent pin damage | Design and verify a conditioned analog interface for the full ±20 A output range; check ADC range, input protection, grounding, offset calibration and measurement polarity before mapping any GPIO | OPEN |
| RISK-016 | D4184 MOSFET board is treated as a 50 A switch or as 3.3 V logic-compatible without verifying its exact devices and board | MOSFET may not be fully enhanced; board/terminal/copper overheating, switching failure or unintended load activation | Verify fitted MOSFET suffix, gate-drive threshold, schematic, SOA, thermal design, board copper, connector ratings and trigger/PWM compatibility at the actual controller voltage | OPEN |
| RISK-017 | Unverified fan/display/LED currents and regulator losses are omitted from the 12 V load budget | Main converter/source may be overloaded; voltage droop, connector heating, resets or poor cooling | Obtain continuous/startup fan current, display/backlight and SD/touch load, LED type/count and MP2315 rail power; close a worst-case load and derating budget before selecting branch protection or enabling loads | OPEN |
| RISK-018 | Main bus is raised to 13 V and directly feeds the nominal 12 V Peltier and two nominal 12 V fans | TEC current/hot-side heat may rise beyond the source, driver or heat-rejection budget; fans may overspeed, overheat or suffer shortened life | Keep 12 V nominal as design basis unless exact TEC and fan datasheets authorize 13 V continuous; use a verified current-controlled TEC stage and a fan-specific supply/control method; verify total rail budget before use | OPEN |
| RISK-019 | Generic D4184 MOSFET modules are assumed to provide adjustable current or universally compatible PWM speed control | Load may receive uncontrolled current; fan/pump electronics may malfunction from supply-line PWM; MOSFET/PCB/terminal heating or motor transients may damage hardware | Treat modules only as unverified switches until schematic, gate-drive, thermal and current ratings are known; distinguish PWM power modulation from closed-loop current regulation; use fan/pump-specific control interfaces and appropriate transient protection | OPEN |
| RISK-020 | Two 12 V nominal pumps are proposed to share one MP2315 module at a reduced 9 V operating point without combined startup-current and thermal verification | MP2315 current limit or module thermal overload may cause rail collapse, pump stall or loss of coolant flow while TEC remains energized | Verify each pump's 9 V minimum start/operate requirement, running/startup current and control method; require combined demand to remain within the exact module's derated continuous capability; provide flow proof and independent TEC shutdown on loss of flow | OPEN |
| RISK-021 | The proposed 9 V pump rail is accepted from a qualitative owner report that the pumps remain running/fast even at 5 V, without verifying simultaneous operation under the final loop head | Both pumps may rotate but deliver inadequate combined flow, one branch may lose flow or fail to restart under restriction/priming conditions, and the Peltier may remain energized without sufficient circulation | Record owner-reported 5 V operation as positive preliminary evidence; verify both pumps simultaneously at the preferred 9 V under the complete hydraulic loop, measure current and total/branch flow, test restart after power interruption, and interlock the Peltier to verified flow | OPEN |
| RISK-022 | Two hydraulically parallel pumps have no branch isolation/non-return provision or their curves are mismatched | A running pump may force reverse flow through a stopped pump; branch flow may be unbalanced or total flow may be below expectation | Use pump curves to calculate the combined operating point; assess a non-return valve on each discharge branch, pressure-drop impact, service isolation and per-branch flow/fault detection; do not assume total flow doubles | OPEN |
| RISK-023 | An external display, touch, SD, driver or pull network loads an ESP32-S3 strapping pin or a boot/programming/memory-reserved GPIO | Board enters download mode, selects an unintended VDD_SPI/JTAG configuration, fails to boot, loses USB/programming/serial access, or conflicts with Octal PSRAM | Keep GPIO0/3/45/46 unallocated; conservatively keep GPIO33–37 unavailable for Octal memory (DevKitC-1 guide explicitly marks GPIO35–37); reserve USB GPIO19/20, UART0 GPIO43/44, and the revision-specific onboard RGB LED pin; verify exact PCB revision and ensure all external driver inputs have hardware-safe reset states | OPEN |
| RISK-024 | Adaptive mode targets a battery-temperature value without a validated measurement point, sensor accuracy, phone/battery thermal limits or dew-point constraints | Cooling demand may be based on a misleading external temperature; excessive cooling or sensor error may drive condensation, moisture ingress or battery/phone thermal exposure outside manufacturer limits | Do not enable closed-loop adaptive cooling until handset identity, sensor location/accuracy, allowed temperature envelope, control limits, stale/open/short sensor response and condensation guard are approved and validated; show sensor validity and inhibit on invalid readings | OPEN |




## Safe-state questions to resolve
- Which loads turn off immediately after a fault?
- Should pump/fan circulation continue after Peltier shutdown, and under which conditions?
- How is flow confirmed?
- Which independent thermal switch/cutoff interrupts the high-power stage?
- What is the fail-safe state if the controller loses power?
- How is condensation prevented or detected?
- How does the owner isolate the supply during service?

Do not set thresholds or choose protective devices until the components and operating envelope are identified.
