with source as (

    select * from {{ source('olist_raw', 'OLIST_ORDER_REVIEWS') }}

),

renamed as (

    select
        review_id,
        order_id,
        review_score,
        review_comment_title as comment_title,
        review_comment_message as comment_message,
        try_to_timestamp_ntz(review_creation_date)       as creation_date,
        try_to_timestamp_ntz(review_answer_timestamp)              as answer_at,

    from source

)

select * from renamed