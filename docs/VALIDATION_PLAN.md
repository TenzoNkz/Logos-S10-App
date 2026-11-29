# Validation Plan

## Evidence ladder
A result must be labeled according to the strongest evidence actually obtained. A source edit or successful compile does not establish electrical or thermal performance.

| Stage | Scope | Required evidence | Current status |
|---|---|---|---|
| V0 | Repository/documentation integrity | Link checker, unit tests, workflow result | BOOTSTRAP |
| V1 | Requirements/design review | Approved requirements, architecture and calculations | NOT STARTED |
| V2 | Firmware static validation | Formatter, compiler warnings, static analysis and unit tests | NOT STARTED |
| V3 | Target compatibility | Exact board/module and reproducible target build | BLOCKED by identity/framework |
| V4 | Low-energy I/O validation | Reviewed pin map, current-limited supply and safe fixture | NOT STARTED |
| V5 | Driver/sensor subsystem validation | Measured electrical behavior and fault/interlock tests | NOT STARTED |
| V6 | Coolant/thermal subsystem validation | Flow, leakage, heat-rejection and condensation evidence | NOT STARTED |
| V7 | Integrated controlled operation | Logged thermal/electrical data and repeatable fault tests | NOT STARTED |

## Required test-record fields
Every physical test record must identify test ID and date/time; board/module marking and revision; firmware SHA and build configuration; source and current limits; Peltier, pump, fan, sensor and heat-exchanger part numbers; ambient temperature and humidity; coolant and flow conditions; instruments and calibration; measurement locations; initial conditions, procedure and abort criteria; observations, deviations, photographs and raw log references.

## Exit gates
A stage cannot pass by inference. V7 must not begin until earlier electrical, sensor, flow and protection gates pass with evidence. No unattended-run claim is allowed without an explicit reliability and fault-recovery campaign.
