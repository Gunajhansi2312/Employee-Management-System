--Total number of employees

SELECT COUNT(*) AS TotalEmployees
FROM Employees;

--Calculate average employee salary

SELECT
    AVG(BasicSalary) AS AverageSalary
FROM EmployeeSalary;

--Find the highest and lowest salary

SELECT
    MAX(BasicSalary) AS HighestSalary,
    MIN(BasicSalary) AS LowestSalary
FROM EmployeeSalary;

--Find the total number of employees in each department.

SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS TotalEmployees
FROM Departments D
INNER JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;

--Display departments having more than 2 employees.

SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS TotalEmployees
FROM Departments D
INNER JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName
HAVING COUNT(E.EmployeeID) > 2;

--Find employees earning more than the average basic salary.

SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    S.BasicSalary
FROM Employees E
INNER JOIN EmployeeSalary S
    ON E.EmployeeID = S.EmployeeID
WHERE S.BasicSalary >
(
    SELECT AVG(BasicSalary)
    FROM EmployeeSalary
);
