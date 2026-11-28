
USE EmployeeManagementDB;
GO

CREATE OR ALTER PROCEDURE sp_GetEmployeeDetails
    @EmployeeID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        E.EmployeeID,
        E.FirstName,
        E.LastName,
        E.Email,
        D.DepartmentName,
        J.JobTitle,
        E.HireDate,
        E.EmploymentStatus
    FROM Employees E
    INNER JOIN Departments D
        ON E.DepartmentID = D.DepartmentID
    INNER JOIN JobRoles J
        ON E.JobRoleID = J.JobRoleID
    WHERE E.EmployeeID = @EmployeeID;
END;
GO
