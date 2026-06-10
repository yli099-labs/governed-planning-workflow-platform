# Semantic Output Contract

The semantic output contract defines what reporting can safely consume.

## Principle

Reports should consume governed planning data. They should not repair raw input behavior.

## Contract Columns

Minimum public-safe contract:

| Column | Meaning |
| --- | --- |
| `entity_code` | Business unit or entity identifier |
| `funding_source_code` | Funding or source category |
| `initiative_code` | Initiative, project, or planning line |
| `business_category_code` | Business classification |
| `period_code` | Planning period or fiscal year |
| `version_code` | Approved semantic version |
| `amount` | Numeric planning amount |
| `source_technical_header` | Optional source-slot lineage for validation and audit |
| `load_batch_id` | Optional traceability key |
| `source_snapshot_id` | Optional source evidence key |

## Version Semantics

Public-safe version examples:

| Version | Meaning | Reporting Behavior |
| --- | --- | --- |
| `PlanningInput` | Current submitted planning input | Loadable when mapped and valid |
| `ApprovedBaseline` | Approved reference version | Usually sourced or pinned separately |
| `ReservedScenario` | Future scenario placeholder | Not loaded until activated |
| `Variance` | Review calculation | Not loaded to formal fact |

## Reporting Becomes Thinner

Once planning output is normalized:

- period and version are explicit fields;
- calculation and buffer fields are excluded upstream;
- reporting models can compare versions consistently;
- pivots and dashboards can use the same contract;
- management packs do not need cycle-specific reshaping.

## Example Output

See [`examples/sample_normalized_planning_output.csv`](../examples/sample_normalized_planning_output.csv).

## SQL Pattern

See [`src/sql/create_semantic_output_contract.sql`](../src/sql/create_semantic_output_contract.sql).
