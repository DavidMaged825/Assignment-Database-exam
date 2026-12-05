1-
SELECT SUM(amount)
FROM payments;


2-
SELECT COUNT(*) cutomer_numbers, city
FROM customers
GROUP BY city
ORDER BY city cutomer_numbers;




3-
SELECT MAX(amount)
FROM payments;


4-
SELECT payments_date
FROM payments
WHERE payment_date LIKE '2005-%-%';

OR
SELECT payments_date
FROM payments
WHERE YEAR(payment_date) = 2005;


5-
SELECT * 
FROM employees
WHERE first_name LIKE 'A%';


6-
SELECT COUNT(DISTINCT job_title) FROM jobs;