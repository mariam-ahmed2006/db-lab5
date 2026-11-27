USE lab4_2304242;

INSERT INTO DEPARTMENT (Dnumber, Dname, mgr_ssn, mgr_start_date) VALUES
(1, 'Engineering', NULL, NULL),
(2, 'Finance', NULL, NULL),
(3, 'Research', NULL, NULL),
(4, 'Marketing', NULL, NULL)
ON DUPLICATE KEY UPDATE Dnumber = VALUES(Dnumber);

INSERT INTO EMPLOYEE (ssn, fname, lname, bdate, address, gender, salary, super_ssn, Dno) VALUES
('100000001', 'Ahmed', 'Ali', '1990-05-12', 'Alexandria, Egypt', 'M', 4500.00, NULL, 1),
('100000005', 'Mona', 'Hassan', '1988-09-20', 'Cairo, Egypt', 'F', 6200.00, NULL, 2),
('100000007', 'Tarek', 'Nabil', '1995-04-18', 'Alexandria, Egypt', 'M', 3200.00, NULL, 4)
ON DUPLICATE KEY UPDATE ssn = VALUES(ssn);

INSERT INTO EMPLOYEE (ssn, fname, lname, bdate, address, gender, salary, super_ssn, Dno) VALUES
('100000002', 'Mariam', 'Omar', '1997-06-15', 'Alexandria, Egypt', 'F', 5500.00, '100000001', 1),
('100000003', 'Omar', 'Khaled', '1998-03-15', 'Alexandria, Egypt', 'M', 3500.00, '100000001', 1),
('100000006', 'Nour', 'Mahmoud', '1999-02-05', 'Cairo, Egypt', 'F', 4000.00, '100000005', 2)
ON DUPLICATE KEY UPDATE ssn = VALUES(ssn);

INSERT INTO EMPLOYEE (ssn, fname, lname, bdate, address, gender, salary, super_ssn, Dno) VALUES
('100000004', 'Youssef', 'Saleh', '2000-11-10', 'Giza, Egypt', 'M', 2800.00, '100000002', 1)
ON DUPLICATE KEY UPDATE ssn = VALUES(ssn);

UPDATE DEPARTMENT SET mgr_ssn = '100000001', mgr_start_date = '2025-01-01'
WHERE Dnumber = 1 AND mgr_ssn IS NULL;
UPDATE DEPARTMENT SET mgr_ssn = '100000005', mgr_start_date = '2025-02-01'
WHERE Dnumber = 2 AND mgr_ssn IS NULL;
UPDATE DEPARTMENT SET mgr_ssn = '100000007', mgr_start_date = '2025-03-01'
WHERE Dnumber = 4 AND mgr_ssn IS NULL;

INSERT INTO PROJECT (Pnumber, Pname, Plocation, Dno) VALUES
(101, 'Website', 'Alexandria', 1),
(102, 'Database', 'Cairo', 1),
(103, 'Payroll', 'Alexandria', 2),
(104, 'Research Study', 'Giza', 3)
ON DUPLICATE KEY UPDATE Pnumber = VALUES(Pnumber);

INSERT INTO WORKS_ON (essn, Pno, hours) VALUES
('100000001', 101, 12.00), ('100000001', 102, 10.00),
('100000002', 101, 15.00), ('100000002', 102, 8.00),
('100000003', 102, 20.00), ('100000004', 101, 5.00),
('100000005', 103, 15.00), ('100000006', 103, 10.00)
ON DUPLICATE KEY UPDATE essn = VALUES(essn);

INSERT INTO DEPENDENT (essn, dependent_name, gender, bdate, relationship) VALUES
('100000001', 'Lina', 'F', '2015-04-01', 'Daughter'),
('100000002', 'Omar', 'M', '2018-07-20', 'Son'),
('100000005', 'Sara', 'F', '1990-01-12', 'Spouse'),
('100000005', 'Ali', 'M', '2019-08-14', 'Son')
ON DUPLICATE KEY UPDATE essn = VALUES(essn);