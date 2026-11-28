CREATE OR ALTER PROCEDURE sp_GetEmployeesByDepartment
    @DepartmentID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        EmployeeID,
        FirstName,
        LastName,
        Email,
        HireDate,
        EmploymentStatus
    FROM Employees
    WHERE DepartmentID = @DepartmentID;
END;
GO
