CREATE DATABASE EXP3;
USE EXP3;

CREATE TABLE Employee (
    E_id INT,
    E_name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2)
);

INSERT INTO Employee VALUES
(1, 'Asha', 22, 25000),
(2, 'Bala', 24, 32000),
(3, 'Charan', 22, 25000),
(4, 'Deepa', 28, 45000),
(5, 'Eshan', 30, 52000);

SELECT * FROM Employee;

SELECT COUNT(E_name) FROM Employee;

SELECT MAX(Age) FROM Employee;

SELECT MIN(Age) FROM Employee;

SELECT * FROM Employee
ORDER BY Salary ASC;

SELECT Salary, COUNT(*) FROM Employee
GROUP BY Salary
ORDER BY Salary;