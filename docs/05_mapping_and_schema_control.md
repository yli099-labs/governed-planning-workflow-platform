# Mapping and Schema Control

The mapping table is the control object that separates stable technical fields from changeable business meaning.

## Why Mapping Matters

Without mapping, every visible header change becomes a downstream schema change. With mapping, the technical field can stay stable while period, version, column type, and load behavior are managed explicitly.

## Example Mapping Grain

One row per technical input slot:

```text
technical_header + period + version + column_type + load_to_output
```

## Core Fields

| Field | Purpose |
| --- | --- |
| `sort_order` | Keeps the visible input sequence controlled |
| `cell_reference` | Optional source-position reference for review |
| `technical_header` | Stable system field name |
| `display_label` | Business-facing label |
| `period_code` | Planning period or fiscal year |
| `version_code` | Planning version meaning |
| `column_type` | Input, reference, reserved, calculation, or metadata |
| `source_type` | User input, pinned reference, formula, reserved, or derived |
| `load_to_output` | Whether the slot flows into formal reporting output |
| `notes` | Public-safe reviewer context |

## Control Rules

- Each technical header must be unique.
- Every loadable slot must map to a valid period and version.
- Reserved and calculation columns must not load to formal output.
- Missing mappings should fail the workflow before reporting.
- Mapping changes should be reviewed before templates are distributed.
- Display labels should be allowed to change without changing technical headers.

## Public-Safe Example

See [`examples/sample_mapping_control.csv`](../examples/sample_mapping_control.csv).

## What This Solves

Mapping turns a volatile input surface into a controlled schema boundary.

The business can change readable labels for a planning cycle, while the workflow still knows which fields are official input, which are reference-only, and which must be excluded from downstream reporting.
