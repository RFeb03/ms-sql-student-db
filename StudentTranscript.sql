USE StudentDB;
GO

CREATE PROCEDURE GetStudentTranscript
    @StudentID INT
AS
BEGIN
    SELECT s.FirstName, s.LastName, c.CourseName, e.Grade, c.Credits
    FROM Enrollments e
    JOIN Students s ON e.StudentID = s.StudentID
    JOIN Courses c ON e.CourseID = c.CourseID
    WHERE s.StudentID = @StudentID;
END
GO

-- Example usage:
-- EXEC GetStudentTranscript 1;
