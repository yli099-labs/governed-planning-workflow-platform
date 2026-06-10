# Sample Input Surface

This synthetic example shows how a business-facing planning surface can remain readable while the system processes stable technical fields.

| Row Type | Entity Code | Funding Source | Initiative | Business Category | P2026 Approved Baseline | P2026 Working Planning | P2026 Reserved Scenario | P2026 Variance |
| --- | --- | --- | --- | --- | ---: | ---: | ---: | ---: |
| Display label | BU100 | FS100 | IN1000 | BC600100 | 118000 | 125000 | 0 | 7000 |
| Technical field | BU100 | FS100 | IN1000 | BC600100 | `ref_001` | `inp_001` | `buf_001` | `cal_001` |

The display labels are for users. The technical fields are for ingestion, mapping, transformation, and reporting control.

Only `inp_001` is loadable in this example. The reference, reserved, and calculation fields are excluded from the formal planning output unless a governed mapping change activates them.
