// Synthetic Power Query pattern.
// Produces mapping-control exceptions before reporting refresh.

let
    Mapping = MappingControl,

    DuplicateTechnicalHeaders =
        Table.SelectRows(
            Table.Group(
                Mapping,
                {"technical_header"},
                {{"row_count", each Table.RowCount(_), Int64.Type}}
            ),
            each [row_count] > 1
        ),

    MissingPeriodOrVersion =
        Table.SelectRows(
            Mapping,
            each [load_to_output] = true
                and (
                    [period_code] = null
                    or [period_code] = ""
                    or [version_code] = null
                    or [version_code] = ""
                )
        ),

    ExcludedTypesMarkedLoadable =
        Table.SelectRows(
            Mapping,
            each [load_to_output] = true
                and List.Contains({"reserved", "calculation"}, [column_type])
        )
in
    [
        DuplicateTechnicalHeaders = DuplicateTechnicalHeaders,
        MissingPeriodOrVersion = MissingPeriodOrVersion,
        ExcludedTypesMarkedLoadable = ExcludedTypesMarkedLoadable
    ]
