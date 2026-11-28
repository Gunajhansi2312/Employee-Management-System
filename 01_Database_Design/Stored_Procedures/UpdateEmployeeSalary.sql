CREATE OR ALTER PROCEDURE sp_UpdateEmployeeSalary
    @EmployeeID INT,
    @NewSalary DECIMAL(10,2),
    @Reason VARCHAR(250)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @OldSalary DECIMAL(10,2);

        SELECT @OldSalary = BasicSalary
        FROM EmployeeSalary WITH (UPDLOCK, HOLDLOCK)
        WHERE EmployeeID = @EmployeeID;

        IF @OldSalary IS NULL
            THROW 50001, 'Employee salary record not found.', 1;

        IF @NewSalary < 0
            THROW 50002, 'Salary cannot be negative.', 1;

        UPDATE EmployeeSalary
        SET BasicSalary = @NewSalary
        WHERE EmployeeID = @EmployeeID;

        INSERT INTO SalaryHistory
        (
            EmployeeID,
            PreviousSalary,
            RevisedSalary,
            RevisionDate,
            RevisionReason
        )
        VALUES
        (
            @EmployeeID,
            @OldSalary,
            @NewSalary,
            GETDATE(),
            @Reason
        );

        COMMIT TRANSACTION;

        SELECT 'Salary updated successfully' AS Message;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;
    END CATCH
END;
GO
