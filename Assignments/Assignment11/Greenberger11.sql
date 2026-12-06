-- Assignment 11: SQL Joins (Jacob Greenberger, CSC 235)
-- Database: hr_data
USE hr_data;

-- Before you start: row counts
SELECT COUNT(*) FROM countries;   -- 25
SELECT COUNT(*) FROM locations;   -- 7

-- Question 1: INNER JOIN (7 rows)
SELECT c.country_name, l.city
FROM countries c
INNER JOIN locations l ON c.country_id = l.country_id
ORDER BY c.country_name;

-- Question 2: LEFT JOIN (28 rows; countries without an office show city = NULL)
SELECT c.country_name, l.city
FROM countries c
LEFT JOIN locations l ON c.country_id = l.country_id
ORDER BY c.country_name;
