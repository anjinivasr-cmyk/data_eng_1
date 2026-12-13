{{config(materialized='ephemeral')}}
with listings as(
    select listing_id,property_type,room_type,city,country,price_per_night_tag,listing_created_at
    from {{ref('one_big_table')}}
)
select * from listings