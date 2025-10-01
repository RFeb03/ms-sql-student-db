-- Create Database
CREATE DATABASE StudentDB;
GO

USE StudentDB;
GO

-- Create Tables
CREATE TABLE Students (
    StudentID INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    DOB DATE,
    EnrollmentDate DATE
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY IDENTITY(1,1),
    CourseName NVARCHAR(100),
    Credits INT
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY IDENTITY(1,1),
    StudentID INT FOREIGN KEY REFERENCES Students(StudentID),
    CourseID INT FOREIGN KEY REFERENCES Courses(CourseID),
    Grade CHAR(2)
);

-- Stored Procedure to Add Student
CREATE PROCEDURE AddStudent
    @FirstName NVARCHAR(50),
    @LastName NVARCHAR(50),
    @DOB DATE,
    @EnrollmentDate DATE
AS
BEGIN
    INSERT INTO Students (FirstName, LastName, DOB, EnrollmentDate)
    VALUES (@FirstName, @LastName, @DOB, @EnrollmentDate);
END
GO

-- Trigger to Ensure Valid Grade
CREATE TRIGGER trg_ValidateGrade
ON Enrollments
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS(SELECT * FROM inserted WHERE Grade NOT IN ('A','B','C','D','F',NULL))
    BEGIN
        RAISERROR('Invalid grade entry.',16,1);
        ROLLBACK TRANSACTION;
    END
END
GO

-- Sample Data
INSERT INTO Courses (CourseName, Credits) VALUES
('Database Systems', 3),
('Network Security', 3),
('Penetration Testing', 3);
