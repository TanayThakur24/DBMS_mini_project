-- ============================================================
-- QUERIES1.SQL - DBMS Mini Project Queries
-- Attendance Reporting | Grade Calculation | Performance Analysis
-- ============================================================

-- ============================================================
-- SECTION 1: ATTENDANCE REPORTING (SIMPLE)
-- ============================================================

-- 1.1: List all students with their attendance records
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) as student_name,
    a.attendance_date,
    a.status
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
ORDER BY s.student_id, a.attendance_date;

-- 1.2: Count present and absent for each student
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) as student_name,
    COUNT(CASE WHEN a.status = 'present' THEN 1 END) as present_count,
    COUNT(CASE WHEN a.status = 'absent' THEN 1 END) as absent_count
FROM Students s
LEFT JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY present_count DESC;

-- 1.3: Attendance summary by date (MIXED - intermediate)
SELECT 
    a.attendance_date,
    COUNT(CASE WHEN a.status = 'present' THEN 1 END) as present_count,
    COUNT(CASE WHEN a.status = 'absent' THEN 1 END) as absent_count
FROM Attendance a
GROUP BY a.attendance_date
ORDER BY a.attendance_date;

-- ============================================================
-- SECTION 2: GRADE CALCULATION (SIMPLE TO MIXED)
-- ============================================================

-- 2.1: List all student grades
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) as student_name,
    c.course_name,
    g.component_name,
    g.marks_obtained,
    g.total_marks
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
JOIN Course c ON g.course_id = c.course_id
ORDER BY s.student_id, c.course_name;

-- 2.2: Total marks for each student per course (MIXED)
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) as student_name,
    c.course_name,
    SUM(g.marks_obtained) as total_marks,
    SUM(g.total_marks) as max_marks
FROM Students s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Course c ON e.course_id = c.course_id
LEFT JOIN Grades g ON s.student_id = g.student_id AND c.course_id = g.course_id
GROUP BY s.student_id, c.course_id, s.first_name, s.last_name, c.course_name
ORDER BY s.student_id, c.course_name;

-- 2.3: Average marks by component type (MIXED)
SELECT 
    g.component_name,
    ROUND(AVG(g.marks_obtained), 2) as average_marks,
    MIN(g.marks_obtained) as min_marks,
    MAX(g.marks_obtained) as max_marks
FROM Grades g
GROUP BY g.component_name;

-- ============================================================
-- SECTION 3: PERFORMANCE ANALYSIS FOR STUDENTS (MIXED)
-- ============================================================

-- 3.1: Student performance scorecard by course
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) as student_name,
    c.course_name,
    ROUND(SUM(g.marks_obtained) / SUM(g.total_marks) * 100, 2) as percentage
FROM Students s
JOIN Enrollment e ON s.student_id = e.student_id
JOIN Course c ON e.course_id = c.course_id
LEFT JOIN Grades g ON s.student_id = g.student_id AND c.course_id = g.course_id
GROUP BY s.student_id, c.course_id, s.first_name, s.last_name, c.course_name
ORDER BY s.student_id, percentage DESC;

-- 3.2: Top 5 performing students by overall marks
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) as student_name,
    SUM(g.marks_obtained) as total_marks_scored
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY total_marks_scored DESC
LIMIT 5;

-- 3.3: Bottom 5 performing students by overall marks
SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) as student_name,
    SUM(g.marks_obtained) as total_marks_scored
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY total_marks_scored ASC
LIMIT 5;

-- 3.4: Average performance of students in each course (MIXED)
SELECT 
    c.course_id,
    c.course_name,
    ROUND(AVG(g.marks_obtained), 2) as avg_marks,
    COUNT(DISTINCT g.student_id) as students_graded
FROM Course c
LEFT JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name
ORDER BY avg_marks DESC;

-- ============================================================
-- END OF QUERIES1.SQL
-- ============================================================
