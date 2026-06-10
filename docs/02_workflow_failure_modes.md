# Workflow Failure Modes

The planning workflow had three main failure modes. Each came from responsibility coupling across layers.

## 1. Input Layer Failure

Old pattern:

```text
Business label = technical field = calculation slot = reporting source
```

Problems:

- visible label changes created downstream break risk;
- input areas, reference fields, calculation fields, and buffer fields were not cleanly separated;
- users needed a readable business surface, while the system needed stable fields;
- annual or cycle changes created avoidable maintenance.

Design response:

- keep the input experience familiar;
- separate user-facing labels from technical field names;
- classify columns as input, reference, reserved, calculation, or excluded;
- protect non-editable areas where feasible;
- treat the input layer as an adoption surface, not the official system schema.

## 2. Ingestion and Transformation Failure

Old pattern:

```text
Wide user-facing input -> manual consolidation -> report-specific reshaping
```

Problems:

- repeated manual consolidation;
- unclear load behavior for reserved or calculation columns;
- brittle transformation logic tied to visible headers;
- blank, buffer, or structural rows flowed too far downstream;
- version and period meaning had to be repaired late in the process.

Design response:

- capture input through a controlled ingestion boundary;
- normalize wide planning slots into long analytical rows;
- use a mapping table to assign period, version, and load behavior;
- filter non-formal fields before the reporting layer;
- make transformation logic repeatable.

## 3. Semantic and Reporting Failure

Old pattern:

```text
Reporting repairs planning data after consolidation
```

Problems:

- reports carried too much cleanup logic;
- version definitions were inconsistent or cycle-specific;
- reporting packs depended on manual reconciliation;
- trust depended on a few expert maintainers.

Design response:

- publish a stable downstream output contract;
- expose period, version, entity, category, and amount as explicit fields;
- keep mapping and transformation decisions upstream;
- let reports consume governed planning data instead of fixing raw input behavior.

## Summary

The workflow did not need a more complicated front end first. It needed a controlled boundary between what users see, what the system stores, how data is transformed, and what reporting consumes.
