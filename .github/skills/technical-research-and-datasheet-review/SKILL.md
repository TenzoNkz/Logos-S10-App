---
name: technical-research-and-datasheet-review
description: Use for ESP32-S3, Peltier, sensor, power-supply, MOSFET, pump, fan, coolant and standards research requiring exact datasheet or revision verification.
---

# Technical Research and Datasheet Review

## Objective
Resolve engineering uncertainty using primary sources and state exactly what the evidence supports.

## Source hierarchy
1. Exact manufacturer datasheet and errata.
2. Official manufacturer hardware guide, schematic, reference design and application note.
3. Applicable standards and authoritative technical publications.
4. Reputable distributor specifications when the exact manufacturer document is unavailable.
5. Marketplace listing, forum or community report only as a lead or hypothesis.

## Procedure
1. State the engineering question and decision that depends on it.
2. Identify exact product, suffix, package, board revision and document revision.
3. Open the primary document and inspect the relevant table, figure, footnote and operating conditions.
4. Separate manufacturer-stated values from calculations, interpretation and assumptions.
5. Normalize units and compare only comparable operating conditions.
6. Resolve conflicting variants; never combine specifications from different suffixes.
7. Record caveats, derating, test fixture, ambient, airflow, measurement bandwidth and reliability limitations.
8. Recommend the smallest next measurement or owner input that would close uncertainty.
9. Save durable findings to docs/research/ and owner-approved choices to an ADR.

## Required research note
Question; exact item/revision; source links and publication/revision; source facts; equations and assumptions; conflicts; applicability; uncertainty; recommendation; next evidence.

## Guardrails
Do not quote a product page as a datasheet. Do not infer ratings from photos or product names. Do not treat a typical value as a guaranteed limit. Do not silently resolve a suffix mismatch.
