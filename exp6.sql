CREATE DATABASE ROLLCALL;
USE ROLLCALL;

CREATE TABLE O_RollCall (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    birth_date DATE
);

CREATE TABLE N_RollCall (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    birth_date DATE
);

INSERT INTO O_RollCall VALUES
(1, 'Amith', '1995-08-15'),
(2, 'Ajay', '1990-12-10');

INSERT INTO N_RollCall VALUES
(1, 'Amith', '1995-08-15'),
(2, 'Ajay', '1990-12-10'),
(3, 'Ravi', '1998-06-12'),
(4, 'Rakesh', '2000-05-18'),
(5, 'Vinay', '1997-09-03');

DELIMITER //

CREATE PROCEDURE MergeRollCall()
BEGIN
    DECLARE done INT DEFAULT 0;

    DECLARE s_id INT;
    DECLARE s_name VARCHAR(50);
    DECLARE s_dob DATE;

    DECLARE c1 CURSOR FOR
        SELECT * FROM N_RollCall;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
    SET done = 1;

    OPEN c1;

    read_loop: LOOP

        FETCH c1 INTO s_id, s_name, s_dob;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        IF NOT EXISTS ( SELECT * FROM O_RollCall
                        WHERE student_id = s_id ) 
        THEN

            INSERT INTO O_RollCall
            VALUES (s_id, s_name, s_dob);

        END IF;

    END LOOP;

    CLOSE c1;

END //

DELIMITER ;

CALL MergeRollCall();

SELECT * FROM O_RollCall;