# Entity Relationship Diagram

## Tables & Relationships

```
┌─────────────────────┐          ┌────────────────────────┐
│     departments     │          │       employees        │
├─────────────────────┤          ├────────────────────────┤
│ PK department_id    │◄────────│ FK department_id       │
│    department_name  │          │ PK employee_id         │
│    location         │          │    first_name          │
│ FK manager_id ──────┼──────►  │    last_name           │
│    created_at       │          │    email               │
└─────────────────────┘          │    phone               │
                                  │    hire_date           │
                                  │    job_title           │
                                  │ FK manager_id ─────────┼──► (self)
                                  │    status              │
                                  │    created_at          │
                                  └────────────────────────┘
                                           │
                   ┌───────────────────────┼───────────────────────┐
                   ▼                                               ▼
   ┌───────────────────────┐                     ┌───────────────────────┐
   │     salary_records    │                     │      job_history      │
   ├───────────────────────┤                     ├───────────────────────┤
   │ PK salary_id          │                     │ PK history_id         │
   │ FK employee_id        │                     │ FK employee_id        │
   │    basic_salary       │                     │ FK department_id      │
   │    bonus              │                     │    job_title          │
   │    deductions         │                     │    start_date         │
   │    net_salary (gen.)  │                     │    end_date           │
   │    pay_month          │                     │    created_at         │
   │    paid_on            │                     └───────────────────────┘
   │    payment_mode       │
   │    created_at         │
   └───────────────────────┘
```

## Key Constraints

| Constraint | Table | Description |
|---|---|---|
| PK | All tables | Auto-increment primary keys |
| FK + CASCADE DELETE | salary_records | Deleting employee removes all salary records |
| FK + SET NULL | employees.department_id | Deleting department sets employee dept to NULL |
| FK + SET NULL | employees.manager_id | Deleting manager sets reports-to field to NULL |
| UNIQUE | employees.email | No duplicate emails allowed |
| UNIQUE | salary_records (employee_id, pay_month) | One salary record per employee per month |
| GENERATED | salary_records.net_salary | Computed as basic + bonus − deductions |

## Normalization

- **1NF** – All attributes are atomic; no repeating groups
- **2NF** – No partial dependencies; all non-key columns depend on the full primary key
- **3NF** – No transitive dependencies; department info is in `departments`, not `employees`
