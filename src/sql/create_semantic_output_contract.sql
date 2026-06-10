-- Synthetic SQL pattern for the governed planning output contract.
-- This is illustrative portfolio code, not production DDL.

create table if not exists planning_output_fact (
    planning_output_id varchar(100) primary key,
    entity_code varchar(50) not null,
    funding_source_code varchar(50) not null,
    initiative_code varchar(50) not null,
    business_category_code varchar(50) not null,
    period_code varchar(20) not null,
    version_code varchar(50) not null,
    amount decimal(18, 2) not null,
    source_technical_header varchar(100),
    load_batch_id varchar(100),
    source_snapshot_id varchar(100),
    mapping_version varchar(50),
    loaded_at_utc timestamp
);

create table if not exists planning_adjustment_fact (
    adjustment_id varchar(100) primary key,
    entity_code varchar(50) not null,
    funding_source_code varchar(50) not null,
    initiative_code varchar(50) not null,
    business_category_code varchar(50) not null,
    period_code varchar(20) not null,
    version_code varchar(50) not null,
    amount_delta decimal(18, 2) not null,
    adjustment_reason varchar(500),
    approval_status varchar(50) not null,
    approved_at_utc timestamp
);

create or replace view reporting_planning_amount as
select
    entity_code,
    funding_source_code,
    initiative_code,
    business_category_code,
    period_code,
    version_code,
    amount,
    'SUBMITTED_INPUT' as amount_source
from planning_output_fact
union all
select
    entity_code,
    funding_source_code,
    initiative_code,
    business_category_code,
    period_code,
    version_code,
    amount_delta as amount,
    'APPROVED_ADJUSTMENT' as amount_source
from planning_adjustment_fact
where approval_status = 'Approved';
