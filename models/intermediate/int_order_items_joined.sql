with items as (

    select * from {{ ref('stg_olist__order_items') }}

),

products as (

    select * from {{ ref('stg_olist__products') }}

),

category_translation as (

    select * from {{ ref('product_category_name_translation') }}

),

sellers as (

    select * from {{ ref('stg_olist__sellers') }}

),

joined as (

    select
        items.order_id,
        items.product_id,
        items.order_item_id,
        items.seller_id,
        items.shipping_limit_date,
        items.item_price,
        items.freight_value,
        items.total_item_value,

        products.category_name_pt,
        coalesce( category_translation.product_category_name_english, products.category_name_pt,'inconnu') as category_name,
        products.weight_g,

        sellers.city,
        sellers.state

    from items
    left join products
        on items.product_id = products.product_id
    left join category_translation
        on products.category_name_pt = category_translation.product_category_name
    left join sellers
        on items.seller_id = sellers.seller_id

)

select * from joined