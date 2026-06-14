# 🏢 Employee Management System

A relational database project built with **MySQL** to manage employee records, department structures, and salary information. The project demonstrates real-world database design, complex SQL querying, and reporting using views.

---

## 📌 Project Overview

| Feature | Details |
|---|---|
| **Database** | MySQL 8.0+ |
| **Tables** | 4 (employees, departments, salary_records, job_history) |
| **Views** | 4 reporting views |
| **SQL Techniques** | JOINs, Subqueries, CTEs, Window Functions, GROUP BY |

---

## 🗄️ Database Schema

```
employee_management
│
├── departments        → Stores department info and manager reference
├── employees          → Core employee records with FK to departments
├── salary_records     → Monthly salary entries (basic, bonus, deductions, net)
└── job_history        → Tracks role/department changes over time
```

### Entity Relationship Overview

- Each **employee** belongs to one **department**
- Each **employee** can have one **manager** (self-referencing FK)
- Each **department** has one **manager** (FK to employees)
- Each employee can have multiple **salary records** (one per month)
- Each employee can have multiple **job history** entries

---

## 📁 Project Structure

```
employee-management-system/
│
├── sql/
│   ├── schema/
│   │   └── 01_create_database.sql      # Database & table creation
│   ├── data/
│   │   └── 02_insert_sample_data.sql   # 15 sample employees + salary data
│   ├── views/
│   │   └── 03_create_views.sql         # 4 reporting views
│   └── queries/
│       └── 04_queries.sql              # 14 SQL queries (JOINs to CTEs)
│
├── docs/
│   └── schema_diagram.md               # ER diagram (text format)
│
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites
- MySQL 8.0 or higher
- MySQL Workbench / DBeaver / any SQL client

### Setup Instructions

```bash
# 1. Clone the repository
git clone https://github.com/your-username/employee-management-system.git
cd employee-management-system

# 2. Log into MySQL
mysql -u root -p

# 3. Run scripts in order
SOURCE sql/schema/01_create_database.sql;
SOURCE sql/data/02_insert_sample_data.sql;
SOURCE sql/views/03_create_views.sql;

# 4. Run any query
SOURCE sql/queries/04_queries.sql;
```

---

## 📊 SQL Features Demonstrated

### ✅ JOINs
- `INNER JOIN`, `LEFT JOIN` across employees, departments, salary records
- Self-join for manager–employee relationships

### ✅ Aggregation
- `COUNT`, `AVG`, `SUM`, `MAX`, `MIN` with `GROUP BY` and `HAVING`

### ✅ Subqueries
- Correlated subqueries for latest salary per employee
- Scalar subqueries for company-wide averages

### ✅ Window Functions
- `RANK()` for salary ranking within departments
- `LAG()` for month-over-month salary trend
- `SUM() OVER()` for running totals

### ✅ CTEs (Common Table Expressions)
- Career change analysis using `WITH` clause
- Salary trend calculations with multi-step logic

### ✅ Views
| View | Purpose |
|---|---|
| `vw_employee_details` | Full employee info with department and manager |
| `vw_department_summary` | Headcount and salary stats per department |
| `vw_monthly_salary_report` | Net pay breakdown per month |
| `vw_unpaid_employees` | Employees without salary record this month |

---

## 📋 Sample Query Output

**Top 5 Highest Paid Employees:**
```sql
SELECT employee_name, job_title, department_name, net_salary
FROM vw_monthly_salary_report
ORDER BY net_salary DESC LIMIT 5;
```

**Salary Rank within Department:**
```sql
SELECT employee_name, department_name, basic_salary,
       RANK() OVER (PARTITION BY department_id ORDER BY basic_salary DESC) AS rank
FROM ...;
```

---

## 🛠️ Skills Used

`SQL` · `MySQL` · `Database Design` · `Normalization` · `JOINs` · `Views` · `Window Functions` · `CTEs` · `Data Reporting`

---

## 👤 Author

**Suraj**  
Connect on [LinkedIn](https://linkedin.com/in/your-profile) · [GitHub](https://github.com/your-username)
