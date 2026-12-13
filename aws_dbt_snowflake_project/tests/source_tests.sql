{{
    config(severity='warn')
}}
select 1 from {{ source('staging', 'bookings') }}
where total_amount <200