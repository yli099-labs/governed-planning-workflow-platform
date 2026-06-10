# Governed Planning Workflow Platform

This public-safe case study describes the redesign of a fragmented enterprise planning workflow into a governed, durable, and reporting-ready data workflow under constrained tooling.

It does not contain production data, credentials, endpoints, organization names, internal system names, real financial values, or real user details. All examples are synthetic and simplified to show the design pattern.

## Thesis

The planning workflow did not fail because users lacked a tool. It failed because input, schema, transformation logic, version meaning, and reporting were tightly coupled.

The redesign separated these responsibilities. Business users kept a familiar input surface, while the system gained stable technical fields, controlled mappings, normalized planning output, and a semantic output contract for reporting.

## Why This Is Not Just Template Cleanup

The value was not in making a workbook neater. The value was creating a governed data product boundary around a workflow that previously depended on manual coordination, individual memory, fragile consolidation logic, and cycle-specific repair work.

The project demonstrates:

- architecture under constrained tooling;
- controlled input boundary design;
- separation of business-facing labels from system fields;
- mapping-controlled ingestion;
- normalization of wide planning input into analytical data;
- semantic output contracts for reporting;
- adoption-friendly governance;
- durable operating model design.

## Architecture at a Glance

```mermaid
flowchart LR
    A[Business input surface] --> B[Controlled ingestion boundary]
    B --> C[Mapping-controlled transformation]
    C --> D[Normalized planning output]
    D --> E[Semantic output contract]
    E --> F[Reporting and review]
```

The core design principle:

```text
The business input surface can stay familiar,
but it must not become the system schema.
```

## Legacy Failure Pattern

Before the redesign, the same artifact often acted as:

- user interface;
- technical schema;
- calculation layer;
- version control mechanism;
- consolidation source;
- informal evidence store;
- reporting preparation layer.

That coupling made each planning cycle slow and fragile. Small changes to visible business labels could break downstream logic, and official reporting depended too heavily on manual checking and reshaping.

## Target Pattern

The redesigned workflow separated the layers:

```text
Controlled input surface
    -> stable technical schema
    -> governed mapping table
    -> repeatable transformation logic
    -> normalized planning output
    -> semantic reporting contract
```

This is a data product pattern applied to a real operating workflow, not a claim that one tool solved every problem.

## Public-Safe Outcome Framing

The workflow remained useful for multiple planning cycles because it solved the right problem:

- business users could still submit planning input through a familiar surface;
- system fields stayed stable across visible label changes;
- mapping rules controlled what each input slot meant;
- non-formal buffer and calculation fields were excluded from official reporting;
- reporting consumed a normalized output instead of repairing raw input behavior;
- the operating model became less dependent on a small number of expert maintainers.

Impact claims are intentionally generalized. The case study frames the improvement as a shift from multi-week manual consolidation toward a shorter controlled reporting cycle.

## Repository Structure

```text
governed-planning-workflow-platform/
|-- README.md
|-- docs/
|   |-- 01_problem_statement.md
|   |-- 02_workflow_failure_modes.md
|   |-- 03_target_architecture.md
|   |-- 04_input_layer_design.md
|   |-- 05_mapping_and_schema_control.md
|   |-- 06_transformation_layer.md
|   |-- 07_semantic_output_contract.md
|   |-- 08_governance_controls.md
|   |-- 09_ai_ready_extension.md
|   `-- 10_tradeoffs_and_lessons.md
|-- diagrams/
|-- examples/
|-- src/
|   |-- power_query/
|   `-- sql/
|-- .gitignore
`-- LICENSE
```

## Evidence Boundary

This repository is a sanitized portfolio reconstruction. It preserves the architectural story and representative design artifacts, while excluding private workbook files, production identifiers, live data extracts, organization-specific implementation details, and local planning prompts.
