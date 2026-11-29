| Last updated | 2026-11-29T14:11:00+07:00 (Asia/Jakarta) |

> Event-driven project marker. It is not a live heartbeat or a GitHub lock.

## Current marker

| Field | Value |
|---|---|
| **STATUS** | **IN_PROGRESS** |
| SESSION STATUS | IN_PROGRESS — Recording owner-confirmed hardware selections for the DIY bill of materials; checking exact Peltier identification and manufacturer evidence before updating canonical hardware records. |
| WORK STATUS | IN_PROGRESS — ESP32-S3 DevKitC-1 N16R8 and Peltier 12708 [12 V / 8 A] are now owner-selected items. Exact physical module identity, supplier/manufacturer, and applicable ratings remain subject to inspection and datasheet confirmation. |
| WORKSPACE | DISKUSI |
| Mode | Read-only technical research plus documentation-only updates to hardware records, project state, handover, active checkpoint and session marker. No source, tests, executable configuration or workflow changes. No hardware operation. |
| Request | 2026-11-29 — Establish a canonical DIY hardware register for the components the owner has selected. |
| Started / completed | 2026-11-29T14:11:00+07:00 / IN_PROGRESS (Asia/Jakarta) |
| Current phase | HARDWARE IDENTIFICATION AND DIY BILL OF MATERIALS |
| Last verified checkpoint | LOGOS-REPOSITORY-QUALITY-001 — WAITING_OWNER; CODE_WORK_PACKAGE NONE; BUILD_APP_TASK NONE. |
| Last verified main before this marker | be0ddda41501d3d08364ad86fe0acdb124a4bae2; recursive tree be0ddda41501d3d08364ad86fe0acdb124a4bae2; 109 entries / 75 blobs / 34 trees; truncated=false. |
| External operation | NONE — no CI, build, firmware, flashing, release or physical-device operation requested or triggered. |
| Next action | Record the two owner-selected items with explicit evidence classes; retain power-stage selection gates until exact component documents and system thermal requirements are available. |
| Scope boundary | Documentation and technical research only. No App/Firmware source, tests, executable configuration, workflow, build, firmware artifact, flashing or physical-device operation. |

## Status vocabulary
SESSION / WORK STATUS: IN_PROGRESS | COMPLETED | BLOCKED | WAITING_OWNER | FAILED | CANCELLED
WORK STATUS may also be RECOVERY_REQUIRED.
EXTERNAL OPERATION STATUS: NONE | QUEUED | IN_PROGRESS | COMPLETED | FAILED | CANCELLED