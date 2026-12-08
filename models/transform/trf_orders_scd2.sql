{{
    config(
        materialized = 'table'
    )
}}

with base as (
    select *,
        CAST(DATE(updated_at) AS DATE) as reference_date
    from {{ source("lab3", "orders") }}
),

last_version_per_day as (
    select *
    from base
    qualify row_number() over (partition by order_id, reference_date order by updated_at desc) = 1
),

version_bounds as (
    select
        order_id,
        order_value,
        currency,
        order_date,
        client_id,
        reference_date,
        reference_date as valid_from,
        lead(reference_date) over (
            partition by order_id
            order by reference_date
        ) - 1 as valid_to
    from last_version_per_day
)

select
    md5(order_id || reference_date) as sk,
    order_id,
    order_value,
    currency,
    order_date,
    client_id,
    valid_to,
    valid_from,
    case when valid_to is null then true else false end as is_active
from version_bounds