SELECT 
    t2.product_category_name, 
    COUNT(t1.order_id) AS qtd_vendida,
    SUM(t1.price) AS faturamento_categoria
FROM olist_order_items_dataset t1
LEFT JOIN olist_products_dataset t2 ON t1.product_id = t2.product_id
GROUP BY t2.product_category_name;

SELECT 
    prod.product_category_name,
    ord.order_status,
    item.price
FROM olist_order_items_dataset AS item
LEFT JOIN olist_products_dataset AS prod 
    ON item.product_id = prod.product_id
LEFT JOIN olist_orders_dataset AS ord 
    ON item.order_id = ord.order_id
LIMIT 10;