USE StudentDB;
GO

CREATE PROCEDURE UpdateGrade
    @EnrollmentID INT,
    @Grade CHAR(2)
AS
BEGIN
    UPDATE Enrollments
    SET Grade = @Grade
    WHERE EnrollmentID = @EnrollmentID;
END
GO

-- Example usage:
-- EXEC UpdateGrade 1, 'B';
