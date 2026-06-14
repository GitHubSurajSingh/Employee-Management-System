-- ============================================================
-- Employee Management System - Sample Data
-- ============================================================

USE employee_management;

-- Disable FK checks temporarily for clean insert order
SET FOREIGN_KEY_CHECKS = 0;

-- ------------------------------------------------------------
-- Departments (manager_id filled after employees are inserted)
-- ------------------------------------------------------------
INSERT INTO departments (department_name, location) VALUES
    ('Human Resources',     'Building A - Floor 1'),
    ('Engineering',         'Building B - Floor 2'),
    ('Finance',             'Building A - Floor 3'),
    ('Sales',               'Building C - Floor 1'),
    ('Marketing',           'Building C - Floor 2'),
    ('Operations',          'Building D - Floor 1');

-- ------------------------------------------------------------
-- Employees
-- ------------------------------------------------------------
INSERT INTO employees (first_name, last_name, email, phone, hire_date, job_title, department_id, manager_id, status) VALUES
    ('Ananya',   'Sharma',   'ananya.sharma@company.com',   '9876543210', '2018-03-15', 'HR Manager',            1, NULL, 'Active'),
    ('Rohan',    'Verma',    'rohan.verma@company.com',     '9876543211', '2019-06-01', 'Engineering Lead',      2, NULL, 'Active'),
    ('Priya',    'Nair',     'priya.nair@company.com',      '9876543212', '2020-01-10', 'Finance Manager',       3, NULL, 'Active'),
    ('Karan',    'Mehta',    'karan.mehta@company.com',     '9876543213', '2017-09-20', 'Sales Manager',         4, NULL, 'Active'),
    ('Sneha',    'Patel',    'sneha.patel@company.com',     '9876543214', '2021-04-05', 'Software Engineer',     2,    2, 'Active'),
    ('Amit',     'Singh',    'amit.singh@company.com',      '9876543215', '2021-07-15', 'Software Engineer',     2,    2, 'Active'),
    ('Deepika',  'Rao',      'deepika.rao@company.com',     '9876543216', '2022-02-28', 'HR Executive',          1,    1, 'Active'),
    ('Vikram',   'Joshi',    'vikram.joshi@company.com',    '9876543217', '2022-05-10', 'Sales Executive',       4,    4, 'Active'),
    ('Meera',    'Kumar',    'meera.kumar@company.com',     '9876543218', '2023-01-03', 'Financial Analyst',     3,    3, 'Active'),
    ('Arjun',    'Gupta',    'arjun.gupta@company.com',     '9876543219', '2023-08-20', 'Junior Engineer',       2,    2, 'Active'),
    ('Kavya',    'Iyer',     'kavya.iyer@company.com',      '9876543220', '2020-11-11', 'Marketing Manager',     5, NULL, 'Active'),
    ('Suresh',   'Pillai',   'suresh.pillai@company.com',   '9876543221', '2021-03-01', 'Operations Manager',    6, NULL, 'Active'),
    ('Nisha',    'Reddy',    'nisha.reddy@company.com',     '9876543222', '2022-09-14', 'Marketing Executive',   5,   11, 'Active'),
    ('Rahul',    'Bose',     'rahul.bose@company.com',      '9876543223', '2023-06-01', 'Operations Executive',  6,   12, 'Active'),
    ('Pooja',    'Desai',    'pooja.desai@company.com',     '9876543224', '2019-12-12', 'Senior Engineer',       2,    2, 'On Leave');

-- Set department managers
UPDATE departments SET manager_id = 1 WHERE department_id = 1;
UPDATE departments SET manager_id = 2 WHERE department_id = 2;
UPDATE departments SET manager_id = 3 WHERE department_id = 3;
UPDATE departments SET manager_id = 4 WHERE department_id = 4;
UPDATE departments SET manager_id = 11 WHERE department_id = 5;
UPDATE departments SET manager_id = 12 WHERE department_id = 6;

-- ------------------------------------------------------------
-- Salary Records (last 3 months for each active employee)
-- ------------------------------------------------------------
INSERT INTO salary_records (employee_id, basic_salary, bonus, deductions, pay_month, paid_on, payment_mode) VALUES
-- Ananya Sharma - HR Manager
(1, 75000, 5000, 8000,  '2024-10-01', '2024-10-31', 'Bank Transfer'),
(1, 75000, 5000, 8000,  '2024-11-01', '2024-11-30', 'Bank Transfer'),
(1, 75000, 8000, 8000,  '2024-12-01', '2024-12-31', 'Bank Transfer'),
-- Rohan Verma - Engineering Lead
(2, 95000, 10000, 12000, '2024-10-01', '2024-10-31', 'Bank Transfer'),
(2, 95000, 10000, 12000, '2024-11-01', '2024-11-30', 'Bank Transfer'),
(2, 95000, 15000, 12000, '2024-12-01', '2024-12-31', 'Bank Transfer'),
-- Priya Nair - Finance Manager
(3, 80000, 7000, 9000,  '2024-10-01', '2024-10-31', 'Bank Transfer'),
(3, 80000, 7000, 9000,  '2024-11-01', '2024-11-30', 'Bank Transfer'),
(3, 80000, 10000, 9000, '2024-12-01', '2024-12-31', 'Bank Transfer'),
-- Karan Mehta - Sales Manager
(4, 70000, 12000, 8500, '2024-10-01', '2024-10-31', 'Bank Transfer'),
(4, 70000, 15000, 8500, '2024-11-01', '2024-11-30', 'Bank Transfer'),
(4, 70000, 20000, 8500, '2024-12-01', '2024-12-31', 'Bank Transfer'),
-- Sneha Patel - Software Engineer
(5, 60000, 3000, 7000,  '2024-10-01', '2024-10-31', 'Bank Transfer'),
(5, 60000, 3000, 7000,  '2024-11-01', '2024-11-30', 'Bank Transfer'),
(5, 60000, 5000, 7000,  '2024-12-01', '2024-12-31', 'Bank Transfer'),
-- Amit Singh - Software Engineer
(6, 58000, 2500, 6800,  '2024-10-01', '2024-10-31', 'Bank Transfer'),
(6, 58000, 2500, 6800,  '2024-11-01', '2024-11-30', 'Bank Transfer'),
(6, 58000, 4000, 6800,  '2024-12-01', '2024-12-31', 'Bank Transfer');

-- ------------------------------------------------------------
-- Job History
-- ------------------------------------------------------------
INSERT INTO job_history (employee_id, job_title, department_id, start_date, end_date) VALUES
(2,  'Junior Engineer',    2, '2019-06-01', '2020-12-31'),
(2,  'Software Engineer',  2, '2021-01-01', '2022-05-31'),
(2,  'Engineering Lead',   2, '2022-06-01', NULL),
(4,  'Sales Executive',    4, '2017-09-20', '2019-06-30'),
(4,  'Senior Sales Exec',  4, '2019-07-01', '2021-03-31'),
(4,  'Sales Manager',      4, '2021-04-01', NULL),
(15, 'Software Engineer',  2, '2019-12-12', '2022-06-30'),
(15, 'Senior Engineer',    2, '2022-07-01', NULL);

SET FOREIGN_KEY_CHECKS = 1;
