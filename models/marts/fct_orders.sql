with orders as (

    select * from {{ ref('int_orders_enriched') }}

),

final as (

    select
        order_id,
        customer_unique_id,
        order_status,
        payment_type,
        customer_state,
        ordered_at,
        delivered_customer_at,
        estimated_delivery_at,
        total_payment_paid,
        max_installements,
        delivery_days,
        delivery_vs_estimat_days,
        max_review_score,
        CASE 
           when delivery_vs_estimat_days <= 0 then true else true end as is_delivered_on_time,
        CASE
           when order_status = 'delivered' then true else false end as is_delivered

    from orders

)

select * from final