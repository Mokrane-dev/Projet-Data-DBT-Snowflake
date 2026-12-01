with payements as (
    select * from {{ref('stg_olist__order_payment')}}
),
aggregated as (
    select
    order_id,
    sum(payment_value) as total_payment_paid,
    count(*) as nb_payment_lines,
    count(nb_installments) as max_installements,
    max(payment_type) as payment_type_sample
    from payements
    group by 1
)
select * from aggregated