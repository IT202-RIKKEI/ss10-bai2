USE dtb_ss10;

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN

    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO

        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('090', i),
            FLOOR(RAND() * 100),
            'Ho Chi Minh City'
        );

        SET i = i + 1;

    END WHILE;

END //

DELIMITER ;

CALL SeedPatients();

SELECT COUNT(*) FROM Patients;

SELECT * FROM Patients LIMIT 10;

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '090250000';

SELECT *
FROM Patients
WHERE Phone = '090250000';

CREATE INDEX idx_phone
ON Patients(Phone);

SHOW INDEX FROM Patients;

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '090250000';

SELECT *
FROM Patients
WHERE Phone = '090250000';

DELIMITER //

CREATE PROCEDURE InsertWithIndex()
BEGIN

    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO

        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('New Patient ', i),
            CONCAT('099', i),
            FLOOR(RAND() * 100),
            'Ha Noi'
        );

        SET i = i + 1;

    END WHILE;

END //

DELIMITER ;

CALL InsertWithIndex();

DROP INDEX idx_phone
ON Patients;

DELIMITER //

CREATE PROCEDURE InsertWithoutIndex()
BEGIN

    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO

        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('No Index Patient ', i),
            CONCAT('088', i),
            FLOOR(RAND() * 100),
            'Da Nang'
        );

        SET i = i + 1;

    END WHILE;

END //

DELIMITER ;

CALL InsertWithoutIndex();

SELECT COUNT(*) FROM Patients;

SHOW INDEX FROM Patients;