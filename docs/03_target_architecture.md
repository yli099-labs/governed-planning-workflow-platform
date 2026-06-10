# Target Architecture

## Architecture Principle

Keep the business input surface familiar, but do not let it become the official reporting schema.

## Layered Design

| Layer | Responsibility | Public-Safe Example |
| --- | --- | --- |
| Input surface | Let distributed users submit planning data with low friction | controlled workbook-style input area |
| Ingestion boundary | Capture fields predictably | stable technical headers and source metadata |
| Mapping control | Translate technical slots into business meaning | period, version, column type, load flag |
| Transformation layer | Convert wide planning input into analytical rows | unpivot, validate, filter, group |
| Normalized output | Publish planning data at a stable grain | entity, category, period, version, amount |
| Semantic contract | Define reporting meaning consistently | approved baseline, planning input, review views |
| Reporting layer | Consume governed data | dashboards, pivots, management packs |

## Target Flow

```text
Business input surface
    -> controlled ingestion boundary
    -> mapping-controlled transformation
    -> normalized planning output
    -> semantic output contract
    -> reporting and review
```

## Why It Works

The architecture works because each layer has one clear job.

- The input layer optimizes for adoption.
- The ingestion layer optimizes for repeatability.
- The mapping layer carries changeable business meaning.
- The transformation layer standardizes shape and quality.
- The output layer gives reporting a stable contract.

This avoided the false choice between user-friendly input and governed reporting. The design allowed both by separating the boundary between them.

## Architecture View

```mermaid
flowchart LR
    subgraph UserLayer[Business-facing layer]
        A[Controlled input surface]
    end

    subgraph SystemLayer[System-controlled layer]
        B[Stable technical schema]
        C[Mapping control]
        D[Transformation workflow]
        E[Normalized planning output]
    end

    subgraph ReportingLayer[Consumption layer]
        F[Semantic reporting contract]
        G[Reporting and review]
    end

    A --> B --> C --> D --> E --> F --> G
```

## Design Boundary

The most important boundary is between display labels and system fields.

Display labels can change for business readability. System fields must remain stable enough for ingestion, transformation, and reporting to survive planning-cycle changes.
