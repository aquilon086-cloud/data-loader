with base as (
    select * except (sk)
    from {{ ref('trf_orders_scd2') }}
),

dates as (
    select day
    from UNNEST((
        select generate_date_array(min(valid_from), max(valid_from))
        from base
    )) as day
)

select base.* FROM base 
    join dates on dates.day between base.valid_from and base.valid_to