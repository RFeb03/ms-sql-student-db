USE StudentDB;
GO

CREATE PROCEDURE EnrollStudent
    @StudentID INT,
    @CourseID INT,
    @Grade CHAR(2) = NULL
AS
BEGIN
    INSERT INTO Enrollments (StudentID, CourseID, Grade)
    VALUES (@StudentID, @CourseID, @Grade);
END
GO

-- Example usage:
-- EXEC EnrollStudent 1, 2, 'A';
