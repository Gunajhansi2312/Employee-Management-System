USE EmployeeManagementDB;
GO

-- Employees
CREATE NONCLUSTERED INDEX IX_Employees_DepartmentID
ON Employees(DepartmentID);
GO

CREATE NONCLUSTERED INDEX IX_Employees_JobRoleID
ON Employees(JobRoleID);
GO

CREATE NONCLUSTERED INDEX IX_Employees_ManagerID
ON Employees(ManagerID);
GO

-- LeaveRequests
CREATE NONCLUSTERED INDEX IX_LeaveRequests_EmployeeID
ON LeaveRequests(EmployeeID);
GO

-- SalaryHistory
CREATE NONCLUSTERED INDEX IX_SalaryHistory_EmployeeID
ON SalaryHistory(EmployeeID);
GO

-- PayrollDetails
CREATE NONCLUSTERED INDEX IX_PayrollDetails_PayrollID
ON PayrollDetails(PayrollID);
GO
