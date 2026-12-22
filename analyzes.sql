with top_products as(
    SELECT
    p.category,
    o.order_id,
    SUM(
        oi.quantity * oi.unit_price * (1-discount_pct/100)
    )as order_revenue
    from orders o
    inner join customers c 
    on o.customer_id = c.customer_id
    inner join order_items oi 
    on o.order_id = oi.order_id 
    inner join products p 
    on p.product_id = oi.product_id
    where status = 'Completed'
    group by p.category,o.order_id
),
raiting_products as (
    select
    category,
    count(distinct order_id) as total_orders,
    sum(order_revenue) as total_revenue,
    avg(order_revenue) as average_order_value,
    min(order_revenue) as min_order,
    max(order_revenue) as max_order
    from top_products
    group by category
)
select * from raiting_products