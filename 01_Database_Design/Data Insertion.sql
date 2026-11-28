USE EmployeeManagementDB;
GO

INSERT INTO Departments (DepartmentName, Location)
VALUES
('IT', 'Hyderabad'),
('HR', 'Chennai'),
('Finance', 'Bangalore'),
('Sales', 'Mumbai'),
('Marketing', 'Pune'),
('Operations', 'Hyderabad');
GO

SELECT * FROM Departments;
INSERT INTO JobRoles (JobTitle, MinimumSalary, MaximumSalary)
VALUES
('IT Manager', 70000, 150000),
('HR Manager', 60000, 120000),
('Finance Manager', 65000, 130000),
('Sales Manager', 60000, 140000),
('Software Developer', 30000, 90000),
('SQL Developer', 35000, 85000),
('HR Executive', 25000, 50000),
('Accountant', 30000, 70000),
('Sales Executive', 25000, 60000),
('Marketing Executive', 25000, 55000),
('Senior Software Engineer', 60000, 120000);
GO

SELECT * FROM JobRoles;
INSERT INTO Employees
(
    FirstName, LastName, Email, PhoneNumber,
    DateOfBirth, Gender, HireDate,
    DepartmentID, JobRoleID, ManagerID, EmploymentStatus
)
VALUES
('Rahul', 'Sharma', 'rahul.sharma@company.com', '9876543210',
 '1985-05-15', 'Male', '2020-01-15', 1, 1, NULL, 'Active'),

('Priya', 'Reddy', 'priya.reddy@company.com', '9876543211',
 '1988-08-20', 'Female', '2021-03-10', 2, 2, NULL, 'Active'),

('Arun', 'Kumar', 'arun.kumar@company.com', '9876543212',
 '1984-11-10', 'Male', '2019-06-20', 3, 3, NULL, 'Active'),

('Sneha', 'Patel', 'sneha.patel@company.com', '9876543213',
 '1987-02-25', 'Female', '2022-02-01', 4, 4, NULL, 'Active');
GO

INSERT INTO Attendance
(
    EmployeeID,
    AttendanceDate,
    CheckInTime,
    CheckOutTime,
    AttendanceStatus,
    WorkingHours
)
VALUES
-- 26 November 2026
(1001, '2026-11-26', '09:00', '18:00', 'Present', 8.00),
(1002, '2026-11-26', '09:15', '18:15', 'Present', 8.00),
(1003, '2026-11-26', '09:00', '18:00', 'Present', 8.00),
(1004, '2026-11-26', '09:10', '18:10', 'Present', 8.00),
(1005, '2026-11-26', '09:05', '18:00', 'Present', 7.92),
(1006, '2026-11-26', '09:15', '18:15', 'Present', 8.00),
(1007, '2026-11-26', NULL, NULL, 'Absent', 0),
(1008, '2026-11-26', '09:00', '18:00', 'Present', 8.00),
(1009, '2026-11-26', '09:10', '18:00', 'Present', 7.83),
(1010, '2026-11-26', NULL, NULL, 'Leave', 0),
(1011, '2026-11-26', '09:00', '18:00', 'Present', 8.00),

-- 27 November 2026
(1001, '2026-11-27', '09:00', '18:00', 'Present', 8.00),
(1002, '2026-11-27', '09:10', '18:00', 'Present', 7.83),
(1003, '2026-11-27', '09:00', '18:00', 'Present', 8.00),
(1004, '2026-11-27', '09:00', '18:15', 'Present', 8.25),
(1005, '2026-11-27', '09:15', '18:00', 'Present', 7.75),
(1006, '2026-11-27', NULL, NULL, 'Absent', 0),
(1007, '2026-11-27', '09:00', '18:00', 'Present', 8.00),
(1008, '2026-11-27', '09:00', '18:00', 'Present', 8.00),
(1009, '2026-11-27', '09:00', '18:00', 'Present', 8.00),
(1010, '2026-11-27', '09:00', '18:00', 'Present', 8.00),
(1011, '2026-11-27', '09:00', '18:00', 'Present', 8.00);
GO

INSERT INTO LeaveRequests
(
    EmployeeID,
    LeaveType,
    StartDate,
    EndDate,
    Reason,
    LeaveStatus,
    ApprovedBy,
    ApprovalDate
)
VALUES
(1005, 'Casual', '2026-12-05', '2026-12-05',
 'Personal work', 'Approved', 1001, '2026-11-25'),

(1006, 'Sick', '2026-11-26', '2026-11-27',
 'Fever and cold', 'Approved', 1001, '2026-11-26'),

(1007, 'Casual', '2026-12-10', '2026-12-11',
 'Family function', 'Pending', NULL, NULL),

(1008, 'Earned', '2026-12-15', '2026-12-17',
 'Vacation', 'Pending', NULL, NULL),

(1009, 'Sick', '2026-11-28', '2026-11-28',
 'Medical appointment', 'Rejected', 1004, '2026-11-27'),

(1010, 'Unpaid', '2026-12-20', '2026-12-20',
 'Personal reasons', 'Approved', 1001, '2026-11-27'),

(1011, 'Earned', '2026-12-22', '2026-12-24',
 'Vacation', 'Approved', 1001, '2026-11-27');
GO

INSERT INTO EmployeeSalary
(
    EmployeeID,
    BasicSalary,
    HRA,
    Allowances,
    Deductions,
    EffectiveDate
)
VALUES
(1001, 100000, 20000, 10000, 5000, '2026-01-01'),
(1002, 80000, 16000, 5000, 4000, '2026-01-01'),
(1003, 85000, 17000, 7000, 5000, '2026-01-01'),
(1004, 75000, 15000, 8000, 4000, '2026-01-01'),
(1005, 50000, 10000, 5000, 2500, '2026-01-01'),
(1006, 55000, 11000, 5000, 3000, '2026-01-01'),
(1007, 35000, 7000, 3000, 1500, '2026-01-01'),
(1008, 45000, 9000, 4000, 2000, '2026-01-01'),
(1009, 40000, 8000, 5000, 2000, '2026-01-01'),
(1010, 35000, 7000, 4000, 1500, '2026-01-01'),
(1011, 75000, 15000, 8000, 4000, '2026-01-01');
GO

INSERT INTO SalaryHistory
(
    EmployeeID,
    PreviousSalary,
    RevisedSalary,
    RevisionDate,
    RevisionReason
)
VALUES
(1005, 42000, 50000, '2026-01-01', 'Annual salary increment'),
(1006, 48000, 55000, '2026-01-01', 'Performance-based increment'),
(1008, 40000, 45000, '2026-01-01', 'Annual salary increment'),
(1011, 65000, 75000, '2026-01-01', 'Promotion to Senior Software Engineer');
GO
INSERT INTO Payroll
(
    EmployeeID,
    PayrollMonth,
    PayrollYear,
    TotalEarnings,
    TotalDeductions,
    NetSalary,
    PaymentDate,
    PayrollStatus
)
VALUES
(1001, 11, 2026, 130000, 5000, 125000, '2026-11-28', 'Paid'),
(1002, 11, 2026, 101000, 4000, 97000, '2026-11-28', 'Paid'),
(1003, 11, 2026, 109000, 5000, 104000, NULL, 'Pending');
GO

INSERT INTO PayrollDetails
(
    PayrollID,
    ComponentName,
    ComponentType,
    Amount
)
VALUES
-- Employee 1001
(1, 'Basic Salary', 'Earning', 100000),
(1, 'HRA', 'Earning', 20000),
(1, 'Allowances', 'Earning', 10000),
(1, 'Deductions', 'Deduction', 5000),

-- Employee 1002
(2, 'Basic Salary', 'Earning', 80000),
(2, 'HRA', 'Earning', 16000),
(2, 'Allowances', 'Earning', 5000),
(2, 'Deductions', 'Deduction', 4000),

-- Employee 1003
(3, 'Basic Salary', 'Earning', 85000),
(3, 'HRA', 'Earning', 17000),
(3, 'Allowances', 'Earning', 7000),
(3, 'Deductions', 'Deduction', 5000);
GO
