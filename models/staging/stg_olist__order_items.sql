with source as (

    select * from {{ source('olist_raw', 'OLIST_ORDER_ITEMS') }}

),

renamed as (

    select
        order_id,
        order_item_id,
        product_id,
        seller_id,

        try_to_timestamp_ntz(shipping_limit_date)       as shipping_limit_date,
        price as item_price,
        freight_value as freight_value,
        (price + freight_value) as total_item_value
    

    from source

)

select * from renamed