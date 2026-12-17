with customers as (
    select 
        customer_id,
        first_name,
        last_name
    from {{ ref('stg_customers') }}
),

orders as (
    select
        customer_id,
        count(order_id) as nb_commandes,
        sum(total_amount) as total_depense
    from {{ ref('fct_orders') }}
    group by customer_id
)

select
    c.customer_id,
    c.first_name,
    c.last_name,
    o.nb_commandes,
    o.total_depense
from customers c
left join orders o on o.customer_id = c.customer_id