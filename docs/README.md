# Engineering Documentation

This folder owns LOGOS product and engineering contracts. Current project facts are summarized in [Project State](../brain/memory/PROJECT_STATE.md); operating permissions and safety rules are owned solely by [Master Policy](../brain/policy/MASTER_POLICY.md).

| Document | Purpose |
|---|---|
| [Project Charter](product/PROJECT_CHARTER.md) | Project purpose, scope and success principles |
| [Flutter App Specification](product/APP_SPECIFICATION.md) | English-only local simulator requirements, UI and pinned Flutter baseline |
| [System Requirements](requirements/SYSTEM_REQUIREMENTS.md) | Traceable functional and non-functional requirements |
| [Requirements Traceability](requirements/REQUIREMENTS_TRACEABILITY.md) | Requirement-to-design-to-test evidence map |
| [Hardware Baseline](requirements/HARDWARE_BASELINE.md) | Controller identity and hardware evidence |
| [Final Wiring Baseline](../hardware/WIRING_FINAL_BASELINE.md) | Consolidated owner-selected GPIO, dual-SPI, SD, actuator-control and power wiring decisions |
| [System Architecture](architecture/SYSTEM_ARCHITECTURE.md) | System decomposition and interface ownership |
| [Firmware Plan](architecture/FIRMWARE_PLAN.md) | Firmware platform and module architecture |
| [Firmware Technical Reference](architecture/FIRMWARE_TECHNICAL_REFERENCE.md) | Firmware architecture and implementation contract |
| [Power and Thermal Design](architecture/POWER_THERMAL_DESIGN.md) | Electrical budget, Peltier and hot-side heat rejection |
| [Safety Register](safety/SAFETY_AND_RISK_REGISTER.md) | Hazards, mitigations and protective design constraints |
| [Validation Plan](validation/VALIDATION_PLAN.md) | Verification stages and acceptance gates |
| [App Build Procedure](validation/APP_BUILD_PROCEDURE.md) | Authorized Flutter source verification and debug APK procedure |
| [Engineering Glossary](glossary/ENGINEERING_GLOSSARY.md) | Project-specific engineering terminology |
| [Architecture Decisions](decisions/README.md) | Numbered architecture decision records |
| [Research Records](research/README.md) | Source-backed research notes and provenance |
| [TFT 2.8-inch / XPT2046 Firmware Review](research/TFT28_ST7789_XPT2046_FIRMWARE_REVIEW.md) | Open AP/OTA, SPI touch diagnosis and non-blocking implementation proposal |
| [Evidence Records](records/README.md) | Inspection, measurement and completed validation records |
| [Templates](templates/README.md) | Reusable copy-ready engineering templates |

The Android App source is present under `app/` as an Android-only Flutter project. Its current source baseline passed exact-SHA Source Validation; the active Code Full package adds regression coverage for the approved simulator interactions. Build App remains pending successful Code Full closeout and a dependent exact-SHA task. The App remains simulation-only and does not interface with hardware. Firmware and physical-system implementation remain governed by their separate requirements and safety gates.

Use templates as starting points, not as proof that a decision, build or test has been completed.
