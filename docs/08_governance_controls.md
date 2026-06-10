# Governance Controls

Governance in this project was pragmatic. It did not mean forcing business users into heavy software before the operating model was ready.

It meant building control into the workflow boundary.

## Control Areas

| Control Area | Purpose |
| --- | --- |
| Technical headers | Keep system fields stable |
| Mapping table | Define period, version, column type, and load behavior |
| Editable regions | Limit user input to intended areas |
| Validation rules | Catch invalid dimensions, versions, and amounts |
| Output contract | Keep reporting consumption stable |
| Exception review | Surface issues before reporting refresh |
| Source traceability | Link formal output back to submitted snapshot where feasible |

## Minimum Governance Rules

- Loadable technical headers must exist in the mapping table.
- Each loadable input slot must have a valid period and version.
- Reserved and calculation slots must not load to formal output.
- Required dimensions must be populated.
- Amount fields must be numeric.
- Duplicate rows at the canonical grain must be resolved or grouped intentionally.
- Source snapshots should be identifiable for review.

## Exception Handling

The goal is not to hide bad data with automation. The goal is to make issues visible before they become reporting problems.

Example exception classes:

- missing mapping;
- invalid version;
- invalid period;
- blank required dimension;
- non-numeric amount;
- duplicate grain;
- excluded field attempted to load.

## Ownership Model

Public-safe ownership framing:

- business contributors own submitted input;
- planning or finance owners own business definitions and final sign-off;
- data workflow owners maintain transformation and validation logic;
- reporting owners consume the governed contract and expose review views.

## Auditability Boundary

The mature model should support traceability from a reported amount back to:

- source snapshot;
- template version;
- mapping version;
- planning version;
- validation result;
- adjustment record, if applicable.

This repository describes the architecture pattern and representative controls. It does not claim that every future-state audit control was part of the original delivered scope.
