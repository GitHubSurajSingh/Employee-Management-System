-- ============================================================
-- Employee Management System - SQL Queries
-- Covers: JOINs, GROUP BY, Subqueries, Window Functions, CTEs
-- ============================================================

USE employee_management;

-- ============================================================
-- SECTION 1: Basic Retrieval with JOINs
-- ============================================================

-- Query 1: List all employees with their department and manager
SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name)        AS employee_name,
    e.job_title,
    e.hire_date,
    e.status,
    d.department_name,
    CONCAT(m.first_name, ' ', m.last_name)        AS manager_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
LEFT JOIN employees   m ON e.manager_id    = m.employee_id
ORDER BY d.department_name, employee_name;

-- Query 2: Employees hired in the last 2 years
SELECT
    CONCAT(first_name, ' ', last_name) AS employee_name,
    job_title,
    hire_date,
    TIMESTAMPDIFF(MONTH, hire_date, CURDATE()) AS months_of_service
FROM employees
WHERE hire_date >= DATE_SUB(CURDATE(), INTERVAL 2 YEAR)
ORDER BY hire_date DESC;

-- ============================================================
-- SECTION 2: Aggregation & Grouping
-- ============================================================

-- Query 3: Department-wise headcount and average salary
SELECT
    d.department_name,
    COUNT(e.employee_id)          AS total_employees,
    ROUND(AVG(sr.basic_salary), 2) AS avg_basic_salary,
    SUM(sr.net_salary)            AS total_net_salary_paid
FROM departments d
LEFT JOIN employees      e  ON d.department_id = e.department_id
LEFT JOIN salary_records sr ON e.employee_id   = sr.employee_id
GROUP BY d.department_id, d.department_name
ORDER BY total_employees DESC;

-- Query 4: Top 5 highest-paid employees (latest salary)
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.job_title,
    d.department_name,
    sr.basic_salary,
    sr.net_salary
FROM employees e
JOIN departments   d  ON e.department_id = d.department_id
JOIN salary_records sr ON e.employee_id  = sr.employee_id
WHERE sr.pay_month = (
    SELECT MAX(pay_month) FROM salary_records
    WHERE employee_id = e.employee_id
)
ORDER BY sr.net_salary DESC
LIMIT 5;

-- ============================================================
-- SECTION 3: Subqueries
-- ============================================================

-- Query 5: Employees earning above the company average salary
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.job_title,
    d.department_name,
    sr.basic_salary
FROM employees e
JOIN departments    d  ON e.department_id = d.department_id
JOIN salary_records sr ON e.employee_id   = sr.employee_id
WHERE sr.basic_salary > (
        SELECT AVG(basic_salary) FROM salary_records
     )
  AND sr.pay_month = (
        SELECT MAX(pay_month) FROM salary_records
        WHERE employee_id = e.employee_id
      )
ORDER BY sr.basic_salary DESC;

-- Query 6: Departments with more than 2 active employees
SELECT
    d.department_name,
    COUNT(e.employee_id) AS active_count
FROM departments d
JOIN employees e ON d.department_id = e.department_id
WHERE e.status = 'Active'
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) > 2
ORDER BY active_count DESC;

-- ============================================================
-- SECTION 4: Window Functions
-- ============================================================

-- Query 7: Salary rank within each department
SELECT
    CONCAT(e.first_name, ' ', e.last_name)         AS employee_name,
    d.department_name,
    sr.basic_salary,
    RANK() OVER (
        PARTITION BY d.department_id
        ORDER BY sr.basic_salary DESC
    )                                               AS salary_rank,
    ROUND(AVG(sr.basic_salary) OVER (
        PARTITION BY d.department_id
    ), 2)                                           AS dept_avg_salary
FROM employees e
JOIN departments    d  ON e.department_id = d.department_id
JOIN salary_records sr ON e.employee_id   = sr.employee_id
WHERE sr.pay_month = (
    SELECT MAX(pay_month) FROM salary_records
    WHERE employee_id = e.employee_id
);

-- Query 8: Running total of salary paid per department (monthly)
SELECT
    d.department_name,
    sr.pay_month,
    SUM(sr.net_salary)                                 AS monthly_payout,
    SUM(SUM(sr.net_salary)) OVER (
        PARTITION BY d.department_id
        ORDER BY sr.pay_month
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    )                                                  AS running_total
FROM salary_records sr
JOIN employees   e ON sr.employee_id   = e.employee_id
JOIN departments d ON e.department_id  = d.department_id
GROUP BY d.department_id, d.department_name, sr.pay_month
ORDER BY d.department_name, sr.pay_month;

-- ============================================================
-- SECTION 5: CTE (Common Table Expressions)
-- ============================================================

-- Query 9: Employees who have changed departments (via job history)
WITH career_changes AS (
    SELECT
        jh.employee_id,
        COUNT(DISTINCT jh.department_id) AS dept_count,
        COUNT(jh.history_id)             AS role_changes
    FROM job_history jh
    GROUP BY jh.employee_id
    HAVING COUNT(DISTINCT jh.department_id) > 1
       OR  COUNT(jh.history_id) > 1
)
SELECT
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.job_title                            AS current_title,
    cc.role_changes,
    cc.dept_count                          AS departments_worked_in
FROM career_changes cc
JOIN employees e ON cc.employee_id = e.employee_id
ORDER BY cc.role_changes DESC;

-- Query 10: Monthly salary trend - MoM change per employee
WITH monthly_net AS (
    SELECT
        employee_id,
        pay_month,
        net_salary,
        LAG(net_salary) OVER (
            PARTITION BY employee_id
            ORDER BY pay_month
        ) AS prev_month_salary
    FROM salary_records
)
SELECT
    CONCAT(e.first_name, ' ', e.last_name)         AS employee_name,
    mn.pay_month,
    mn.net_salary,
    mn.prev_month_salary,
    ROUND(mn.net_salary - mn.prev_month_salary, 2) AS salary_change,
    CASE
        WHEN mn.prev_month_salary IS NULL THEN 'First Record'
        WHEN mn.net_salary > mn.prev_month_salary  THEN 'Increased'
        WHEN mn.net_salary < mn.prev_month_salary  THEN 'Decreased'
        ELSE 'No Change'
    END                                            AS trend
FROM monthly_net mn
JOIN employees e ON mn.employee_id = e.employee_id
ORDER BY employee_name, mn.pay_month;

-- ============================================================
-- SECTION 6: Reporting Queries (uses Views)
-- ============================================================

-- Query 11: Full employee details report
SELECT * FROM vw_employee_details
ORDER BY department_name, employee_name;

-- Query 12: Current month salary report
SELECT * FROM vw_monthly_salary_report
WHERE pay_month = DATE_FORMAT(CURDATE(), '%Y-%m-01');

-- Query 13: Employees not yet paid this month
SELECT * FROM vw_unpaid_employees;

-- Query 14: Department summary dashboard
SELECT * FROM vw_department_summary
ORDER BY total_employees DESC;
