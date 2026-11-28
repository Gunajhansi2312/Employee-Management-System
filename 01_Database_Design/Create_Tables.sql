
USE EmployeeManagementDB;
GO

-- 1. Departments
CREATE TABLE Departments
(
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE,
    Location VARCHAR(100),
    CreatedDate DATETIME DEFAULT GETDATE()
);
GO

-- 2. JobRoles
CREATE TABLE JobRoles
(
    JobRoleID INT IDENTITY(1,1) PRIMARY KEY,
    JobTitle VARCHAR(100) NOT NULL UNIQUE,
    MinimumSalary DECIMAL(10,2) NOT NULL,
    MaximumSalary DECIMAL(10,2) NOT NULL,

    CHECK (MinimumSalary >= 0),
    CHECK (MaximumSalary >= MinimumSalary)
);
GO

-- 3. Employees
CREATE TABLE Employees
(
    EmployeeID INT IDENTITY(1001,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    PhoneNumber VARCHAR(15),
    DateOfBirth DATE,
    Gender VARCHAR(20),
    HireDate DATE NOT NULL,
    DepartmentID INT NOT NULL,
    JobRoleID INT NOT NULL,
    ManagerID INT,
    EmploymentStatus VARCHAR(20) DEFAULT 'Active',
    CreatedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID),

    FOREIGN KEY (JobRoleID)
        REFERENCES JobRoles(JobRoleID),

    FOREIGN KEY (ManagerID)
        REFERENCES Employees(EmployeeID),

    CHECK (Gender IN ('Male', 'Female', 'Other')),

    CHECK (EmploymentStatus IN
        ('Active', 'Inactive', 'Resigned'))
);
GO

-- 4. Attendance
CREATE TABLE Attendance
(
    AttendanceID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT NOT NULL,
    AttendanceDate DATE NOT NULL,
    CheckInTime TIME,
    CheckOutTime TIME,
    AttendanceStatus VARCHAR(20) NOT NULL,
    WorkingHours DECIMAL(5,2),

    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID),

    UNIQUE (EmployeeID, AttendanceDate),

    CHECK (AttendanceStatus IN
        ('Present', 'Absent', 'Leave', 'Half-Day', 'Holiday')),

    CHECK (WorkingHours >= 0)
);
GO

-- 5. LeaveRequests
CREATE TABLE LeaveRequests
(
    LeaveID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT NOT NULL,
    LeaveType VARCHAR(30) NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    Reason VARCHAR(500),
    LeaveStatus VARCHAR(20) DEFAULT 'Pending',
    AppliedDate DATETIME DEFAULT GETDATE(),
    ApprovedBy INT,
    ApprovalDate DATETIME,

    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID),

    FOREIGN KEY (ApprovedBy)
        REFERENCES Employees(EmployeeID),

    CHECK (EndDate >= StartDate),

    CHECK (LeaveType IN
        ('Casual', 'Sick', 'Earned', 'Unpaid')),

    CHECK (LeaveStatus IN
        ('Pending', 'Approved', 'Rejected', 'Cancelled'))
);
GO

-- 6. EmployeeSalary
CREATE TABLE EmployeeSalary
(
    SalaryID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT NOT NULL UNIQUE,
    BasicSalary DECIMAL(10,2) NOT NULL,
    HRA DECIMAL(10,2) DEFAULT 0,
    Allowances DECIMAL(10,2) DEFAULT 0,
    Deductions DECIMAL(10,2) DEFAULT 0,
    EffectiveDate DATE NOT NULL,
    CreatedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID),

    CHECK (BasicSalary >= 0),
    CHECK (HRA >= 0),
    CHECK (Allowances >= 0),
    CHECK (Deductions >= 0)
);
GO

-- 7. SalaryHistory
CREATE TABLE SalaryHistory
(
    SalaryHistoryID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT NOT NULL,
    PreviousSalary DECIMAL(10,2) NOT NULL,
    RevisedSalary DECIMAL(10,2) NOT NULL,
    RevisionDate DATE DEFAULT GETDATE(),
    RevisionReason VARCHAR(250),

    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID),

    CHECK (PreviousSalary >= 0),
    CHECK (RevisedSalary >= 0)
);
GO

-- 8. Payroll
CREATE TABLE Payroll
(
    PayrollID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT NOT NULL,
    PayrollMonth INT NOT NULL,
    PayrollYear INT NOT NULL,
    TotalEarnings DECIMAL(10,2) NOT NULL,
    TotalDeductions DECIMAL(10,2) NOT NULL,
    NetSalary DECIMAL(10,2) NOT NULL,
    PaymentDate DATE,
    PayrollStatus VARCHAR(20) DEFAULT 'Pending',
    GeneratedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID),

    UNIQUE (EmployeeID, PayrollMonth, PayrollYear),

    CHECK (PayrollMonth BETWEEN 1 AND 12),
    CHECK (PayrollYear >= 2000),

    CHECK (TotalEarnings >= 0),
    CHECK (TotalDeductions >= 0),
    CHECK (NetSalary >= 0),

    CHECK (NetSalary = TotalEarnings - TotalDeductions),

    CHECK (PayrollStatus IN
        ('Pending', 'Processed', 'Paid', 'Failed'))
);
GO

-- 9. PayrollDetails
CREATE TABLE PayrollDetails
(
    PayrollDetailID INT IDENTITY(1,1) PRIMARY KEY,
    PayrollID INT NOT NULL,
    ComponentName VARCHAR(100) NOT NULL,
    ComponentType VARCHAR(20) NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (PayrollID)
        REFERENCES Payroll(PayrollID),

    CHECK (ComponentType IN
        ('Earning', 'Deduction')),

    CHECK (Amount >= 0)
);
GO

-- Verify table creation
SELECT  name , type_desc  from sys.objects where type_desc='USER_TABLE'
GO
