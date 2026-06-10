// Synthetic Power Query pattern.
// Converts wide planning slots into a normalized planning output.
// Assumes LandingInput and MappingControl queries already exist.

let
    Source = LandingInput,
    Mapping = MappingControl,

    DimensionColumns = {
        "entity_code",
        "funding_source_code",
        "initiative_code",
        "business_category_code",
        "source_snapshot_id"
    },

    PlanningSlotColumns =
        List.Select(
            Table.ColumnNames(Source),
            each Text.StartsWith(_, "inp_")
                or Text.StartsWith(_, "ref_")
                or Text.StartsWith(_, "buf_")
                or Text.StartsWith(_, "cal_")
        ),

    Unpivoted =
        Table.Unpivot(
            Source,
            PlanningSlotColumns,
            "technical_header",
            "amount"
        ),

    WithMapping =
        Table.NestedJoin(
            Unpivoted,
            {"technical_header"},
            Mapping,
            {"technical_header"},
            "mapping",
            JoinKind.LeftOuter
        ),

    ExpandedMapping =
        Table.ExpandTableColumn(
            WithMapping,
            "mapping",
            {"period_code", "version_code", "column_type", "load_to_output"},
            {"period_code", "version_code", "column_type", "load_to_output"}
        ),

    LoadableRows =
        Table.SelectRows(
            ExpandedMapping,
            each [load_to_output] = true
                and [amount] <> null
                and [amount] <> 0
        ),

    NormalizedColumns =
        Table.SelectColumns(
            LoadableRows,
            DimensionColumns & {"period_code", "version_code", "amount"}
        ),

    GroupedToContract =
        Table.Group(
            NormalizedColumns,
            {
                "entity_code",
                "funding_source_code",
                "initiative_code",
                "business_category_code",
                "period_code",
                "version_code"
            },
            {{"amount", each List.Sum([amount]), type number}}
        )
in
    GroupedToContract
