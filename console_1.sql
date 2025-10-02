CREATE DATABASE IF NOT EXISTS tech_company DEFAULT CHARACTER SET utf8;
USE tech_company;

-- den skal droppes i rigtig rækkefølge pga. foreign keys
DROP TABLE IF EXISTS employees_leaders;
DROP TABLE IF EXISTS leaders;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_number INTEGER,
    department_name VARCHAR(30),
    office_location VARCHAR(30),
    PRIMARY KEY (department_number)
);

CREATE TABLE employees (
    employee_number INTEGER,
    employee_name VARCHAR(30),
    job_title VARCHAR(30),
    manager_id INTEGER,
    hire_date DATE,
    salary DECIMAL(10,2),
    commission DECIMAL(10,2),
    department_number INTEGER,
    PRIMARY KEY (employee_number),
    FOREIGN KEY (department_number) REFERENCES departments(department_number)
);

INSERT INTO departments (department_number, department_name, office_location) VALUES (10, 'ACCOUNTING', 'NEW YORK');
INSERT INTO departments (department_number, department_name, office_location) VALUES (20, 'RESEARCH', 'DALLAS');
INSERT INTO departments (department_number, department_name, office_location) VALUES (30, 'SALES', 'CHICAGO');
INSERT INTO departments (department_number, department_name, office_location) VALUES (40, 'OPERATIONS', 'BOSTON');

INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7369, 'SMITH', 'CLERK', 7902, '1980-12-17', 800, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7499, 'ALLEN', 'SALESMAN', 7698, '1981-02-20', 1600, 300, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7521, 'WARD', 'SALESMAN', 7698, '1981-02-22', 1250, 500, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7566, 'JONES', 'MANAGER', 7839, '1981-04-02', 2975, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7654, 'MARTIN', 'SALESMAN', 7698, '1981-09-28', 1250, 1400, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7698, 'BLAKE', 'MANAGER', 7839, '1981-05-01', 2850, NULL, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7782, 'CLARK', 'MANAGER', 7839, '1981-06-09', 2450, NULL, 10);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7788, 'SCOTT', 'ANALYST', 7566, '1987-04-19', 3000, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7839, 'KING', 'PRESIDENT', NULL, '1981-11-17', 5000, NULL, NULL);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7844, 'TURNER', 'SALESMAN', 7698, '1981-09-08', 1500, 0, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7876, 'ADAMS', 'CLERK', 7788, '1987-05-23', 1100, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7900, 'JAMES', 'CLERK', 7698, '1981-12-03', 950, NULL, 30);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7902, 'FORD', 'ANALYST', 7566, '1981-12-03', 3000, NULL, 20);
INSERT INTO employees (employee_number, employee_name, job_title, manager_id, hire_date, salary, commission, department_number) VALUES (7934, 'MILLER', 'CLERK', 7782, '1982-01-23', 1300, NULL, 10);

COMMIT;

-- opgave1
SELECT employee_number
FROM employees
WHERE employee_name = 'MARTIN';

-- opgave2
SELECT *
FROM employees
WHERE salary > 1500;

-- opgave3
SELECT employee_name
FROM employees
WHERE job_title = 'SALESMAN'
  AND salary > 1300;

-- opgave4
SELECT employee_name
FROM employees
WHERE job_title <> 'SALESMAN';

-- opgave5
SELECT employee_name, salary * 0.9 AS salary_after_deduction
FROM employees
WHERE job_title = 'CLERK';

-- opgave6
SELECT employee_name
FROM employees
WHERE hire_date < '1981-05-01';

-- opgave7
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC;

-- opgave8
SELECT department_name, office_location
FROM departments
ORDER BY office_location;

-- opgave9
SELECT department_name
FROM departments
WHERE office_location = 'NEW YORK';

-- opgave10
SELECT employee_name
FROM employees
WHERE employee_name LIKE 'J%S'
  AND job_title = 'MANAGER';

-- opgave11
SELECT COUNT(*) AS total_employees
FROM employees;

-- opgave12
SELECT SUM(salary) AS total_salary
FROM employees;

-- opgave13
SELECT AVG(salary) AS avg_salary_dept20
FROM employees
WHERE department_number = 20;

-- opgave14
SELECT DISTINCT job_title
FROM employees;

-- opgave15
SELECT department_number, COUNT(*) AS num_employees
FROM employees
GROUP BY department_number;

-- opgave16
SELECT department_number, MAX(salary) AS max_salary
FROM employees
GROUP BY department_number
ORDER BY max_salary DESC;

-- opgave17
SELECT SUM(salary + IFNULL(commission,0)) AS total_compensation
FROM employees;

-- opgave18
SELECT *
FROM employees e
INNER JOIN departments d
    ON e.department_number = d.department_number;

-- opgave19
SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_number = d.department_number
ORDER BY e.employee_name ASC;

-- opgave20
SELECT e.employee_name, d.department_name
FROM employees e
LEFT JOIN departments d
    ON e.department_number = d.department_number;

-- opgave21
SELECT d.department_name, COUNT(e.employee_number) AS num_employees
FROM employees e
RIGHT JOIN departments d
    ON e.department_number = d.department_number
GROUP BY d.department_name;

-- opgave22
SELECT e.employee_name AS employee, m.employee_name AS manager
FROM employees e
JOIN employees m
    ON e.manager_id = m.employee_number
ORDER BY e.employee_name;

-- opgave23
SELECT department_number, COUNT(*) AS number_of_employees
FROM employees
GROUP BY department_number
HAVING number_of_employees > 3;

-- opgave24
SELECT employee_name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- opret tabel leaders
CREATE TABLE leaders (
    leader_id INTEGER PRIMARY KEY,
    leader_name VARCHAR(30)
);

-- indsæt nogle leaders
INSERT INTO leaders (leader_id, leader_name) VALUES (1, 'Leader A');
INSERT INTO leaders (leader_id, leader_name) VALUES (2, 'Leader B');
INSERT INTO leaders (leader_id, leader_name) VALUES (3, 'Leader C');

-- step2
CREATE TABLE employees_leaders (
    employee_number INTEGER,
    leader_id INTEGER,
    PRIMARY KEY (employee_number, leader_id),
    FOREIGN KEY (employee_number) REFERENCES employees(employee_number),
    FOREIGN KEY (leader_id) REFERENCES leaders(leader_id)
);

-- link nogle employees til leaders
INSERT INTO employees_leaders (employee_number, leader_id) VALUES (7369, 1); -- SMITH -> Leader A
INSERT INTO employees_leaders (employee_number, leader_id) VALUES (7499, 2); -- ALLEN -> Leader B
INSERT INTO employees_leaders (employee_number, leader_id) VALUES (7521, 2); -- WARD -> Leader B
INSERT INTO employees_leaders (employee_number, leader_id) VALUES (7654, 3); -- MARTIN -> Leader C
INSERT INTO employees_leaders (employee_number, leader_id) VALUES (7844, 3); -- TURNER -> Leader C

-- step3
SELECT e.employee_name, l.leader_name
FROM employees e
JOIN employees_leaders el ON e.employee_number = el.employee_number
JOIN leaders l ON el.leader_id = l.leader_id
ORDER BY e.employee_name;
show databases;
USE tech_company;
SHOW TABLES;
SELECT * FROM employees LIMIT 5;
