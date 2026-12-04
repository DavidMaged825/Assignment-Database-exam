CREATE DATABASE Anything;

use Anything;

CREATE TABLE employees(
    employee_id INT Primary Key Auto_Increment,
    name VARCHAR(100) Not Null,
    email VARCHAR(100) Unique Not Null,
    salary DECIMAL(10, 2) Not Null,
    hire_date DATE Not Null
);