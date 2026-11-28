# Employee Management System – Database Schema

## Overview
This database is designed to manage employees, departments, job roles, attendance, leave requests, salary structures, and payroll processing.

## Tables

### 1. Departments
Stores department details such as department name and location.

### 2. JobRoles
Stores job titles and salary ranges.

### 3. Employees
Stores employee personal details, employment information, department, job role, and manager.

### 4. Attendance
Stores daily employee attendance, check-in/check-out time, status, and working hours.

### 5. LeaveRequests
Stores leave applications, leave type, dates, reason, approval status, and approver.

### 6. EmployeeSalary
Stores the employee's current salary structure, including basic salary, HRA, allowances, and deductions.

### 7. SalaryHistory
Stores employee salary revisions and previous salary information.

### 8. Payroll
Stores monthly payroll information, total earnings, total deductions, net salary, and payment status.

### 9. PayrollDetails
Stores detailed payroll components such as basic salary, HRA, allowances, PF, and other deductions.

## Relationships

- Departments → Employees: One-to-Many
- JobRoles → Employees: One-to-Many
- Employees → Employees: Self-referencing Manager relationship
- Employees → Attendance: One-to-Many
- Employees → LeaveRequests: One-to-Many
- Employees → EmployeeSalary: One-to-One
- Employees → SalaryHistory: One-to-Many
- Employees → Payroll: One-to-Many
- Payroll → PayrollDetails: One-to-Many

## Database Design Principles

- Primary keys uniquely identify records.
- Foreign keys enforce referential integrity.
- UNIQUE constraints prevent duplicate data.
- CHECK constraints validate data.
- DEFAULT constraints provide default values.
- Database structure is designed to reduce redundancy and support normalization.
