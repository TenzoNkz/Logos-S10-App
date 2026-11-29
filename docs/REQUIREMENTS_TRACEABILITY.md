# Requirements Traceability Matrix

The matrix links owner intent to design records and future verification. A blank or TBD verification reference is not a pass.

| Requirement ID | Requirement source | Design owner | Verification method | Evidence location | Status |
|---|---|---|---|---|---|
| SYS-001 | SYSTEM_REQUIREMENTS.md | SYSTEM_ARCHITECTURE.md | Module identification and system review | docs/records/ | OWNER-DEFINED |
| SYS-002 | SYSTEM_REQUIREMENTS.md | HARDWARE_BASELINE.md / ADR-0001 | Physical board/module inspection | docs/records/ | PROVISIONAL |
| SYS-003 | SYSTEM_REQUIREMENTS.md | POWER_THERMAL_DESIGN.md / FIRMWARE_PLAN.md | Sensor fault and thermal response tests | docs/records/ | PROPOSED |
| SYS-004 | SYSTEM_REQUIREMENTS.md | POWER_THERMAL_DESIGN.md / SAFETY_AND_RISK_REGISTER.md | Electrical design review and protection test | docs/records/ | PROPOSED |
| SYS-005 | SYSTEM_REQUIREMENTS.md | SYSTEM_ARCHITECTURE.md / FIRMWARE_PLAN.md | Interlock fault-injection test | docs/records/ | PROPOSED |
| SYS-006 | SYSTEM_REQUIREMENTS.md | FIRMWARE_PLAN.md | Unit and hardware fault tests | tests/ and docs/records/ | PROPOSED |
| SYS-007 | SYSTEM_REQUIREMENTS.md | POWER_THERMAL_DESIGN.md | Dew-point analysis and condensation inspection | docs/records/ | PROPOSED |
| SYS-008 | SYSTEM_REQUIREMENTS.md | POWER_THERMAL_DESIGN.md / hardware/POWER_TREE.md | Schematic and wiring review | hardware/ | PROPOSED |
| SYS-009 | SYSTEM_REQUIREMENTS.md | FIRMWARE_PLAN.md | Telemetry contract and tests | firmware/ and tests/ | PROPOSED |
| SYS-010 | SYSTEM_REQUIREMENTS.md | VALIDATION_PLAN.md | Reproducible test report for any performance claim | docs/records/ | PROPOSED |\n| SYS-011 | SYSTEM_REQUIREMENTS.md | SYSTEM_ARCHITECTURE.md / POWER_THERMAL_DESIGN.md / SAFETY_AND_RISK_REGISTER.md | Confirm handset identity and external interface; controlled thermal test under documented workload/ambient conditions; inspect condensation, leakage and device temperature response | docs/records/ | OWNER-DEFINED — target/method only; design and verification open |

## Update rules

- Add a stable requirement ID before implementing a non-trivial behavior.
- Update this matrix when a requirement is approved, changed, deferred or verified.
- Cite the exact design record and test/evidence ID.
- Verification status applies only to the recorded hardware/software revision and test conditions.
- Do not mark a requirement VERIFIED because a test was written or a workflow compiled.
