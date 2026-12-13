{{ config(materialized='ephemeral') }}
with bookings as(
    select booking_id,booking_date,booking_status,created_at
    from {{ref('one_big_table')}}
)
select * from bookings
