# Transformation Layer

The transformation layer converts user-friendly planning input into system-friendly analytical data.

## Transformation Responsibilities

- Combine submitted input into a consistent landing shape.
- Preserve stable technical headers.
- Filter structural blanks and non-business rows.
- Unpivot wide planning slots into long analytical rows.
- Join each technical slot to mapping control.
- Keep only rows authorized for formal output.
- Validate dimensions, period, version, and amount.
- Group data to the reporting grain.

## Conceptual Flow

```text
Landing rows
    -> clean and type
    -> unpivot planning slots
    -> join mapping control
    -> filter loadable rows
    -> validate dimensions and versions
    -> group to normalized output grain
```

## Canonical Output Grain

The normalized planning output should have one row per:

```text
entity_code
+ funding_source_code
+ initiative_code
+ business_category_code
+ period_code
+ version_code
```

The value field is a numeric planning amount. Source metadata can be retained for traceability, but reporting should consume the stable grain.

## Why Normalize Earlier

Normalizing earlier reduces downstream complexity:

- reports do not need to understand the wide input layout;
- period and version are explicit values, not embedded in headers;
- validation can run before reporting;
- future sources can map into the same output contract;
- AI-assisted review becomes more feasible because meaning is structured.

## Reference Snippets

- [`src/power_query/normalize_planning_slots.pq`](../src/power_query/normalize_planning_slots.pq)
- [`src/sql/planning_dq_checks.sql`](../src/sql/planning_dq_checks.sql)

These snippets are synthetic patterns, not production code.
