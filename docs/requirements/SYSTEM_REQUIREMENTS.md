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
| SYS-010 | Thermal performance claims shall be tied to repeatable test configuration and measurement records. | PROPOSED | Completed validation report |
| SYS-011 | The intended cooled object shall be a handphone, using an external WTC (Water Cooling) concept. | OWNER-DEFINED — target and method only | Exact phone identity, external thermal interface, operating/load envelope, and repeatable thermal/condensation/leakage validation |

## Requirements still needed
Before numerical requirements are approved, record the exact phone brand/model and case/accessory state; intended workload (for example, gaming, video capture or charging); expected phone surface-temperature behavior and thermal limits from applicable manufacturer evidence; target cooling outcome; heat load; coolant/cold-side ranges; ambient temperature and humidity; maximum hot-side temperature; input power limits; noise, size, serviceability, leakage and condensation constraints; operating duration and duty cycle. The WTC loop and handset contact interface remain unselected.

## Change control
Do not silently change an approved requirement. Record the owner decision and rationale, update the traceability matrix, and preserve previous evidence. A proposed requirement is not an owner-approved product commitment.

## Owner UI feature requirements — LOGOS S10 ULTRA — 2026-11-30

These requirements define the intended embedded two-display interface. The Android simulator is a separate UI-prototyping reference and does not replace the embedded interface or authorize Firmware/source implementation.

| ID | Requirement | Initial status | Acceptance evidence / unresolved design |
|---|---|---|---|
| SYS-012 | The 2.8-inch touchscreen shall be the primary interactive control surface for the cooling system, operating mode, temperature target, pump/fan controls and RGB controls. | OWNER-DEFINED — UI intent | Delivered module pinout, touch controller/driver identification, screen navigation and hardware-in-loop touch/control test |
| SYS-013 | The Peltier shall have a master ON/OFF control and an adjustable output command in 10-percentage-point increments from 0–100%, while its supply rail remains at a fixed approved voltage. | OWNER-DEFINED — requested behavior; power-stage implementation OPEN | Define exact TEC power-stage topology, current/thermal limits, zero-output behavior, PWM/current regulation method and fault response; verify command-to-electrical-output behavior. The UI term shall be “Peltier Output”, not motor “speed”. |
| SYS-014 | Pump and fan commands shall be adjustable in 10-percentage-point increments. They shall be automatically enabled and shall not expose an individual OFF command while the Peltier is active. | OWNER-DEFINED — requested behavior; control interface OPEN | Verify each actual pump/fan control method and minimum safe command; prove forced-on interlock, flow/airflow adequacy, fault shutdown and post-run cooldown behavior. |
| SYS-015 | The 1.8-inch display shall be a read-only telemetry panel showing total power in watts, Peltier output, pump speed, fan speed and RGB state. | OWNER-DEFINED | Verify watt measurement source, calibration/measurement location, refresh behavior and agreement with the primary control state; confirm display readability and update rate |
| SYS-016 | Adaptive mode shall allow the owner to set a target battery temperature and shall automatically regulate cooling output toward that target. | OWNER-DEFINED — feature intent; control specification OPEN | Identify battery-temperature sensor/source and placement, exact handset and manufacturer limits, allowed setpoint envelope, control law, hysteresis/rate limits, sensor-fault behavior, condensation limit and safety overrides |
| SYS-017 | The primary touchscreen shall expose RGB LED control. | OWNER-DEFINED — control feature requested; detailed behavior OPEN | Confirm LED type, channel topology, driver, supported colors/effects/brightness and power budget; prototype color presets/brightness are design suggestions, not approved hardware behavior |
| SYS-018 | The embedded UI shall use English-only wording (one language only), dark Liquid Glass styling with gray/charcoal/black surfaces and restrained gold accents, fluid animation, and the header “LOGOS S10 ULTRA” with “DEVELOPED BY HORIZON” beneath it. | OWNER-DEFINED — visual direction | Review final layout on the actual 2.8-inch and 1.8-inch panel resolutions; check contrast, touch-target size, animation frame rate and reduced-motion/low-power behavior |

### UI semantics and safety constraints

- A Peltier has no motor speed. Its percentage is a requested power/output level, not RPM and not a promise of linear cooling capacity. The user-visible label is **Peltier Output**.
- “Fixed voltage” means the selected supply voltage is not a user-adjustable UI control. The percentage command still requires a verified TEC power stage. A generic MOSFET switch module must not be assumed to provide safe closed-loop current regulation.
- Pump and fan controls must be interlocked so they cannot be independently switched OFF while the Peltier is active. The actual minimum safe pump flow/fan airflow and the post-run cooling state are not yet defined.
- Adaptive mode's battery target is a user setpoint request only. Its permitted range cannot be approved until exact handset/battery limits, sensor source/placement, thermal interface and dew-point conditions are known. Loss, stale data or implausible battery-temperature readings must inhibit or safely override cooling.
- The prototype uses sample values and a demonstration response only. It is not a controller algorithm, operating-temperature recommendation, sensor calibration, telemetry source or hardware validation.
- The 1.8-inch watt figure must ultimately be derived from a defined and calibrated voltage/current measurement path. Do not present a calculated placeholder as measured watts.
- The owner-approved Flutter Android App specified in docs/product/APP_SPECIFICATION.md is a local-only interactive UI simulator/reference for the embedded display behavior. It remains separate from the ESP32-S3 TFT Firmware implementation and does not control physical hardware. App source and App-owned tests are implemented under CODE_WORK_PACKAGE by Eksekusi Code Full!; formatter/analyzer/test re-check, Android debug APK build and artifact/QC are owned by the dependent BUILD_APP_TASK after successful Code Full closeout.
