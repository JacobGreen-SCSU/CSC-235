-- Assignment 10: SQL Queries (Jacob Greenberger, CSC 235)
-- Database: hr_data
USE hr_data;

-- 1. Employees with a salary equal to or greater than $10,000 (10 rows)
SELECT *
FROM employees
WHERE salary >= 10000;

-- 2. Employees (id and last name only) hired after the year 1990 (36 rows)
SELECT employee_id, last_name
FROM employees
WHERE hire_date > '1990-12-31';

-- 3. Employees in the IT department (5 rows)
SELECT *
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM departments
    WHERE department_name = 'IT'
);
