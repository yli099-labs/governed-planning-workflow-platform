# Input Layer Design

The input layer was designed for adoption. It kept a familiar business planning surface while preventing that surface from becoming the system schema.

## Input Layer Goals

- Make submission easy for business contributors.
- Keep visible labels understandable.
- Protect reference and formula areas where feasible.
- Make official input slots explicit.
- Keep technical fields stable behind the visible layer.
- Avoid pushing technical schema knowledge onto business users.

## Column Classification

| Column Type | Purpose | Load to Formal Output |
| --- | --- | --- |
| Input | Formal user-entered planning amount | Yes |
| Reference | Approved baseline or pinned reference value | Usually no, unless sourced formally |
| Reserved | Future scenario or capacity placeholder | No until activated |
| Calculation | Review calculation or variance helper | No |
| Metadata | Entity, category, source, or workflow context | Used for keys and traceability |

## Business Labels Versus System Fields

Business users see readable labels such as:

```text
P2026 Working Planning
P2026 Approved Baseline
P2026 Variance
```

The system processes stable fields such as:

```text
inp_001
ref_001
cal_001
```

This separation allows the visible label to evolve without breaking downstream logic.

## Protection and Usability

Pragmatic controls:

- editable areas are clear and limited;
- reference fields and formulas are locked where feasible;
- technical headers are hidden or protected from casual edits;
- data validation constrains common fields;
- non-formal buffer and calculation columns are excluded upstream.

## Design Tradeoff

The input layer was not designed to be a perfect enterprise application. It was designed to be a realistic bridge between business adoption and governed downstream data.

That tradeoff was intentional. A workflow that business users avoid will not produce better planning data, even if its technical design looks cleaner on paper.
