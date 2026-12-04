SELECT e.name, d.department_name, s.salary
FROM employees e
JOIN departments d on e.department_id = d.department_id
JOIN Salaries s on e.employee_id = s.employee_id;