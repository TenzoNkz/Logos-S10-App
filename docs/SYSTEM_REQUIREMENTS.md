# System Requirements — Initial Register

The cooling target and method are now owner-defined as a handphone cooled using a WTC (Water Cooling) concept. Numerical performance targets remain TBD until the exact phone, operating load, thermal envelope, Peltier identity and power source are identified.

## Requirement status
- OWNER-DEFINED — directly stated by the owner.
- PROPOSED — engineering requirement proposed for owner review.
- APPROVED — explicitly approved by the owner.
- VERIFIED — acceptance evidence exists for the identified system revision.
- BLOCKED — dependency prevents evaluation.
- DEFERRED — deliberately postponed with reason.

## Initial requirements
| ID | Requirement | Initial status | Acceptance evidence |
|---|---|---|---|
| SYS-001 | The system shall use a Peltier-based thermoelectric cooling stage. | OWNER-DEFINED | Exact module and architecture decision |
| SYS-002 | The controller target shall be the owner-selected ESP32-S3 DevKitC-1 N16R8. | OWNER-DEFINED / IDENTITY PROVISIONAL | Physical board/module identification |
| SYS-003 | The system shall monitor thermal variables needed to protect cold and hot sides. | PROPOSED | Sensor allocation and fault-injection test |
| SYS-004 | The Peltier stage shall have independent overcurrent and thermal protection. | PROPOSED | Electrical design review and protection test |
| SYS-005 | The Peltier stage shall not enable without required coolant and hot-side conditions. | PROPOSED | Interlock specification and fault test |
| SYS-006 | Invalid, stale or implausible safety-critical sensor data shall produce a defined safe state. | PROPOSED | Firmware test and hardware fault-injection evidence |
| SYS-007 | Cold surfaces and nearby electronics shall have a condensation-control strategy. | PROPOSED | Dew-point analysis and physical inspection |
| SYS-008 | Controller and high-current load power domains shall have a documented distribution and return scheme. | PROPOSED | Schematic review |
| SYS-009 | Firmware shall expose diagnostic state for faults and interlock inhibition. | PROPOSED | Interface contract and tests |
| SYS-010 | Thermal performance claims shall be tied to repeatable test configuration and measurement records. | PROPOSED | Completed validation report |\n| SYS-011 | The intended cooled object shall be a handphone, using an external WTC (Water Cooling) concept. | OWNER-DEFINED — target and method only | Exact phone identity, external thermal interface, operating/load envelope, and repeatable thermal/condensation/leakage validation |

## Requirements still needed
Before numerical requirements are approved, record the exact phone brand/model and case/accessory state; intended workload (for example, gaming, video capture or charging); expected phone surface-temperature behavior and thermal limits from applicable manufacturer evidence; target cooling outcome; heat load; coolant/cold-side ranges; ambient temperature and humidity; maximum hot-side temperature; input power limits; noise, size, serviceability, leakage and condensation constraints; operating duration and duty cycle. The WTC loop and handset contact interface remain unselected.

## Change control
Do not silently change an approved requirement. Record the owner decision and rationale, update the traceability matrix, and preserve previous evidence. A proposed requirement is not an owner-approved product commitment.
