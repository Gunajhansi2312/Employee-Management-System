CREATE  OR ALTER  PROCEDURE  dbo.ApproveLeaveRequest
AS
BEGIN 
SELECT
    E.EmployeeID,
    E.FirstName + ' ' + E.LastName AS EmployeeName,
    D.DepartmentName,

    COUNT(A.AttendanceID) AS TotalRecordedDays,

    SUM(CASE
            WHEN A.AttendanceStatus = 'Present'
            THEN 1 ELSE 0
        END) AS PresentDays,

    SUM(CASE
            WHEN A.AttendanceStatus = 'Absent'
            THEN 1 ELSE 0
        END) AS AbsentDays,

    SUM(CASE
            WHEN A.AttendanceStatus = 'WorkFromHome'
            THEN 1 ELSE 0
        END) AS WorkFromHomeDays,

    SUM(CASE
            WHEN A.AttendanceStatus = 'Leave'
            THEN 1 ELSE 0
        END) AS LeaveDays

FROM Employees E

INNER JOIN Departments D
    ON E.DepartmentID = D.DepartmentID

LEFT JOIN Attendance A
    ON E.EmployeeID = A.EmployeeID
    AND MONTH(A.AttendanceDate) = MONTH(GETDATE())
    AND YEAR(A.AttendanceDate) = YEAR(GETDATE())

WHERE E.EmploymentStatus = 'Active'

GROUP BY
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    D.DepartmentName

ORDER BY E.EmployeeID;

END;


---EXEC ApproveLeaveRequest
