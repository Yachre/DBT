with source as (
    select * from {{ source('projet_dbt', 'raw_orders') }}
),
renamed as (
    select
        id as Orders_id,
        ordered_at as Order_date,
        subtotal as HTT,
        tax_paid as Taxe,
        customer as Customer_id,
        order_total as TTC,
        store_id as Store_id
    from source
)
select * from renamed