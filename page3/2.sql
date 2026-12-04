SELECT customer_name, order_date
FROM Customer c
JOIN Orders o
on c.customer_id = o.customer_id;