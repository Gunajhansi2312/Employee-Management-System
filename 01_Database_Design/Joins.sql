
USE EmployeeManagementDB;
GO

-- Employee and Department Details

SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    D.DepartmentName,
    D.Location
FROM Employees E
INNER JOIN Departments D
    ON E.DepartmentID = D.DepartmentID
ORDER BY E.EmployeeID;
GO


SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    D.DepartmentName,
    D.Location
FROM Employees E
LEFT JOIN Departments D
    ON E.DepartmentID = D.DepartmentID;


## Departments with Employees
  
SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    D.DepartmentID,
    D.DepartmentName,
    D.Location
FROM Employees E
RIGHT JOIN Departments D
    ON E.DepartmentID = D.DepartmentID;

## Job Roles with Employees
  
SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    J.JobRoleID,
    J.JobTitle
FROM Employees E
RIGHT JOIN JobRoles J
    ON E.JobRoleID = J.JobRoleID;

## Employees and Departments
  
SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    D.DepartmentName
FROM Employees E
FULL OUTER JOIN Departments D
    ON E.DepartmentID = D.DepartmentID;
