SELECT c.customer_name, o.order_id
FROM Customer c
LEFT JOIN Orders o 
ON c.customer_id = o.customer_id;