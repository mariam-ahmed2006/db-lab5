CREATE DATABASE IF NOT EXISTS lab4_2304242 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE lab4_2304242;

CREATE TABLE IF NOT EXISTS DEPARTMENT (
    Dnumber INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL,
    mgr_ssn CHAR(9),
    mgr_start_date DATE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS EMPLOYEE (
    ssn CHAR(9) PRIMARY KEY,
    fname VARCHAR(30) NOT NULL,
    lname VARCHAR(30) NOT NULL,
    bdate DATE,
    address VARCHAR(100),
    gender CHAR(1),
    salary DECIMAL(10,2) NOT NULL,
    super_ssn CHAR(9),
    Dno INT NOT NULL,
    CONSTRAINT fk_employee_department FOREIGN KEY (Dno) REFERENCES DEPARTMENT(Dnumber),
    CONSTRAINT fk_employee_supervisor FOREIGN KEY (super_ssn) REFERENCES EMPLOYEE(ssn)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS PROJECT (
    Pnumber INT PRIMARY KEY,
    Pname VARCHAR(50) NOT NULL,
    Plocation VARCHAR(50),
    Dno INT NOT NULL,
    CONSTRAINT fk_project_department FOREIGN KEY (Dno) REFERENCES DEPARTMENT(Dnumber)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS WORKS_ON (
    essn CHAR(9) NOT NULL,
    Pno INT NOT NULL,
    hours DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (essn, Pno),
    CONSTRAINT fk_work_employee FOREIGN KEY (essn) REFERENCES EMPLOYEE(ssn),
    CONSTRAINT fk_work_project FOREIGN KEY (Pno) REFERENCES PROJECT(Pnumber)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS DEPENDENT (
    essn CHAR(9) NOT NULL,
    dependent_name VARCHAR(50) NOT NULL,
    gender CHAR(1),
    bdate DATE,
    relationship VARCHAR(30) NOT NULL,
    PRIMARY KEY (essn, dependent_name),
    CONSTRAINT fk_dependent_employee FOREIGN KEY (essn) REFERENCES EMPLOYEE(ssn)
) ENGINE=InnoDB;

SET @manager_fk_sql = IF(
    EXISTS (
        SELECT 1 FROM information_schema.TABLE_CONSTRAINTS
        WHERE CONSTRAINT_SCHEMA = DATABASE()
          AND TABLE_NAME = 'DEPARTMENT'
          AND CONSTRAINT_NAME = 'fk_department_manager'
    ),
    'SELECT 1',
    'ALTER TABLE DEPARTMENT ADD CONSTRAINT fk_department_manager FOREIGN KEY (mgr_ssn) REFERENCES EMPLOYEE(ssn)'
);
PREPARE manager_fk_statement FROM @manager_fk_sql;
EXECUTE manager_fk_statement;
DEALLOCATE PREPARE manager_fk_statement;
