CREATE DATABASE EXP5;
USE EXP5;

CREATE TABLE Employee (
    E_id INT,
    E_name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2)
);

INSERT INTO Employee VALUES
(1, 'Samarth', 30, 50000),
(2, 'Ramesh', 25, 45000),
(3, 'Seema', 35, 62000),
(4, 'Dennis', 28, 52000),
(5, 'Rehman', 32, 58000);

SELECT * FROM Employee;

DELIMITER //

CREATE PROCEDURE EmployeeCursor()
BEGIN
    DECLARE done INT DEFAULT 0;

    DECLARE v_id INT;
    DECLARE v_name VARCHAR(50);
    DECLARE v_age INT;
    DECLARE v_salary DECIMAL(10,2);

    DECLARE emp_cursor CURSOR FOR
        SELECT * FROM Employee;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
    SET done = 1;

    OPEN emp_cursor;

    read_loop: LOOP

        FETCH emp_cursor
        INTO v_id, v_name, v_age, v_salary;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        SELECT v_id, v_name, v_age, v_salary;

    END LOOP;

    CLOSE emp_cursor;

END //

DELIMITER ;

CALL EmployeeCursor();