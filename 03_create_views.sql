-- ============================================================
-- Employee Management System - Views
-- ============================================================

USE employee_management;

-- ------------------------------------------------------------
-- View 1: Employee Full Details
-- Combines employee, department, and manager info
-- ------------------------------------------------------------
CREATE OR REPLACE VIEW vw_employee_details AS
SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name)           AS employee_name,
    e.email,
    e.phone,
    e.hire_date,
    e.job_title,
    e.status,
    d.department_name,
    d.location                                         AS department_location,
    CONCAT(m.first_name, ' ', m.last_name)            AS manager_name,
    TIMESTAMPDIFF(YEAR, e.hire_date, CURDATE())       AS years_of_service
FROM employees e
LEFT JOIN departments  d ON e.department_id = d.department_id
LEFT JOIN employees    m ON e.manager_id    = m.employee_id;

-- ------------------------------------------------------------
-- View 2: Department Summary
-- Headcount and salary statistics per department
-- ------------------------------------------------------------
CREATE OR REPLACE VIEW vw_department_summary AS
SELECT
    d.department_id,
    d.department_name,
    d.location,
    CONCAT(m.first_name, ' ', m.last_name)            AS manager_name,
    COUNT(e.employee_id)                               AS total_employees,
    SUM(CASE WHEN e.status = 'Active'   THEN 1 ELSE 0 END) AS active_employees,
    SUM(CASE WHEN e.status = 'On Leave' THEN 1 ELSE 0 END) AS on_leave,
    ROUND(AVG(sr.basic_salary), 2)                    AS avg_basic_salary,
    MAX(sr.basic_salary)                               AS max_basic_salary,
    MIN(sr.basic_salary)                               AS min_basic_salary
FROM departments d
LEFT JOIN employees    e  ON d.department_id = e.department_id
LEFT JOIN employees    m  ON d.manager_id    = m.employee_id
LEFT JOIN salary_records sr ON e.employee_id = sr.employee_id
                            AND sr.pay_month = (
                                SELECT MAX(pay_month)
                                FROM salary_records s2
                                WHERE s2.employee_id = e.employee_id
                            )
GROUP BY d.department_id, d.department_name, d.location, manager_name;

-- ------------------------------------------------------------
-- View 3: Monthly Salary Report
-- Net salary breakdown for all employees per month
-- ------------------------------------------------------------
CREATE OR REPLACE VIEW vw_monthly_salary_report AS
SELECT
    sr.pay_month,
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name)  AS employee_name,
    e.job_title,
    d.department_name,
    sr.basic_salary,
    sr.bonus,
    sr.deductions,
    sr.net_salary,
    sr.payment_mode,
    sr.paid_on
FROM salary_records sr
JOIN employees   e ON sr.employee_id   = e.employee_id
JOIN departments d ON e.department_id  = d.department_id
ORDER BY sr.pay_month DESC, d.department_name, employee_name;

-- ------------------------------------------------------------
-- View 4: Employees with No Salary Record This Month
-- Useful for payroll alerts
-- ------------------------------------------------------------
CREATE OR REPLACE VIEW vw_unpaid_employees AS
SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.email,
    e.job_title,
    d.department_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
WHERE e.status = 'Active'
  AND e.employee_id NOT IN (
        SELECT employee_id
        FROM salary_records
        WHERE pay_month = DATE_FORMAT(CURDATE(), '%Y-%m-01')
      );
