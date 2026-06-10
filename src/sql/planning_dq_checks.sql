-- Synthetic data quality checks for the governed planning output contract.
-- Adjust syntax to the target warehouse before production use.

-- Missing required dimensions.
select *
from planning_output_fact
where entity_code is null
   or funding_source_code is null
   or initiative_code is null
   or business_category_code is null;

-- Invalid or unmapped version codes.
select f.*
from planning_output_fact f
left join valid_planning_version v
    on f.version_code = v.version_code
where v.version_code is null;

-- Duplicate canonical grain.
select
    entity_code,
    funding_source_code,
    initiative_code,
    business_category_code,
    period_code,
    version_code,
    count(*) as row_count
from planning_output_fact
group by
    entity_code,
    funding_source_code,
    initiative_code,
    business_category_code,
    period_code,
    version_code
having count(*) > 1;

-- Reserved or calculation fields should not appear in formal output.
select f.*
from planning_output_fact f
join mapping_control m
    on f.source_technical_header = m.technical_header
where m.column_type in ('reserved', 'calculation')
  and m.load_to_output = false;
