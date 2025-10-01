import pyodbc

# Connect to MS-SQL Server
conn = pyodbc.connect(
    'DRIVER={ODBC Driver 17 for SQL Server};'
    'SERVER=localhost;'
    'DATABASE=StudentDB;'
    'Trusted_Connection=yes;'
)

cursor = conn.cursor()

# Retrieve all students and their enrollments
cursor.execute('''
SELECT s.StudentID, s.FirstName, s.LastName, e.CourseID, c.CourseName, e.Grade
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID
''')

rows = cursor.fetchall()

# Generate simple GPA report (assuming A=4, B=3, C=2, D=1, F=0)
grade_points = {'A':4, 'B':3, 'C':2, 'D':1, 'F':0}

report = {}

for row in rows:
    student = f"{row.FirstName} {row.LastName}"
    if student not in report:
        report[student] = {'total_points':0, 'courses':0}
    if row.Grade:
        report[student]['total_points'] += grade_points.get(row.Grade, 0)
        report[student]['courses'] += 1

# Print GPA report
for student, data in report.items():
    gpa = data['total_points'] / data['courses'] if data['courses'] > 0 else 0
    print(f"{student}: GPA = {gpa:.2f}")
