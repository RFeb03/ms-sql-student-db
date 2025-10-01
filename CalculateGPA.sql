USE StudentDB;
GO

CREATE PROCEDURE CalculateGPA
    @StudentID INT
AS
BEGIN
    DECLARE @TotalPoints FLOAT = 0;
    DECLARE @TotalCredits FLOAT = 0;

    SELECT 
        @TotalPoints = SUM(
            CASE e.Grade
                WHEN 'A' THEN 4 * c.Credits
                WHEN 'B' THEN 3 * c.Credits
                WHEN 'C' THEN 2 * c.Credits
                WHEN 'D' THEN 1 * c.Credits
                WHEN 'F' THEN 0
                ELSE 0
            END
        ),
        @TotalCredits = SUM(c.Credits)
    FROM Enrollments e
    JOIN Courses c ON e.CourseID = c.CourseID
    WHERE e.StudentID = @StudentID;

    SELECT s.FirstName, s.LastName, 
           CASE WHEN @TotalCredits > 0 THEN @TotalPoints / @TotalCredits ELSE 0 END AS GPA
    FROM Students s
    WHERE s.StudentID = @StudentID;
END
GO

-- Example usage:
-- EXEC CalculateGPA 1;
