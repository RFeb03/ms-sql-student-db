USE StudentDB;
GO

CREATE PROCEDURE AddCourse
    @CourseName NVARCHAR(100),
    @Credits INT
AS
BEGIN
    INSERT INTO Courses (CourseName, Credits)
    VALUES (@CourseName, @Credits);
END
GO

-- Example usage:
-- EXEC AddCourse 'Cybersecurity Fundamentals', 3;
