with base as (
    select *
    from {{ ref('trf_orders_scd2') }}
),

days as (
    select day 
    from unnest((
        select generate_date_array(min(valid_from), max(valid_from))
        from base
    )) as day
)

select base.* from base
    join days on days.day between base.valid_from and base.valid_to