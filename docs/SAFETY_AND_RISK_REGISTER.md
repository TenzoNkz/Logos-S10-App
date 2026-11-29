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

## Safe-state questions to resolve
- Which loads turn off immediately after a fault?
- Should pump/fan circulation continue after Peltier shutdown, and under which conditions?
- How is flow confirmed?
- Which independent thermal switch/cutoff interrupts the high-power stage?
- What is the fail-safe state if the controller loses power?
- How is condensation prevented or detected?
- How does the owner isolate the supply during service?

Do not set thresholds or choose protective devices until the components and operating envelope are identified.
