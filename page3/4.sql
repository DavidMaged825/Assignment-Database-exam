SELECT department_id
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 3 AND AVG(salary) > 5000;
