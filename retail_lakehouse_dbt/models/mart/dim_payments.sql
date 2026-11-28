with payment_types as (

    select distinct
        payment_type

    from {{ ref('stg_payments') }}

    where payment_type is not null

)

select
    row_number() over (
        order by payment_type
    ) as payment_key,

    payment_type

from payment_types