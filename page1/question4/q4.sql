SELECT customer_name, SUM(total_price) as "Total amount"
FROM Orders
GROUP BY customer_name;