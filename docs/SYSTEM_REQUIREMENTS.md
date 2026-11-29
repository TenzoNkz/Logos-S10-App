# System Requirements — Initial Register

Numerical performance targets remain TBD until the cooling load, Peltier module and power source are identified.

## Requirement status
- PROPOSED — candidate requirement awaiting owner approval.
- APPROVED — owner-approved and traceable.
- VERIFIED — acceptance evidence exists for the stated configuration.
- BLOCKED — dependency prevents evaluation.
- DEFERRED — deliberately postponed with reason.

## Initial requirements
| ID | Requirement | Initial status | Acceptance evidence |
|---|---|---|---|
| SYS-001 | The system shall use a Peltier-based thermoelectric cooling stage. | OWNER-DEFINED | Exact module and architecture decision |
| SYS-002 | The embedded controller shall be based on the owner-reported ESP32 DevKitC-1 N16R8 platform. | PROVISIONAL | Physical board/module identification |
| SYS-003 | The system shall monitor thermal variables needed to protect cold and hot sides. | PROPOSED | Sensor allocation and fault-injection test |
| SYS-004 | The Peltier stage shall have independent overcurrent and thermal protection. | PROPOSED | Electrical review and protection test |
| SYS-005 | The Peltier stage shall not enable without required coolant and hot-side conditions. | PROPOSED | Interlock specification and fault test |
| SYS-006 | Invalid, stale or implausible safety-critical sensor data shall produce a defined safe state. | PROPOSED | Firmware test and hardware fault-injection evidence |
| SYS-007 | Cold surfaces and nearby electronics shall have a condensation-control strategy. | PROPOSED | Dew-point analysis and physical inspection |
| SYS-008 | Controller and high-current load power domains shall have a documented distribution and return scheme. | PROPOSED | Schematic review |
| SYS-009 | Firmware shall expose diagnostic state for faults and interlock inhibition. | PROPOSED | Interface contract and tests |
| SYS-010 | Thermal performance claims shall be tied to repeatable test configuration and measurement records. | APPROVED | Completed validation report |

## Requirements still needed
Before numerical requirements are approved, record cooling target and heat load; desired coolant/cold-side ranges; ambient temperature and humidity range; maximum hot-side temperature; maximum input voltage/current/power; noise, size, serviceability and cost; operating duration and duty cycle.

Do not fill numerical values from generic Peltier marketing claims.
