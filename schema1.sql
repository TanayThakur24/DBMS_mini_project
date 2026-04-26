"/* Table 1 - Students */"

CREATE TABLE Students (
    student_id INT PRIMARY KEY ,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) ,
    enrollment_date DATE ,
);

/* Table 2 - Departments */

CREATE TABLE Departments (
    department_id INT PRIMARY KEY ,
    department_name VARCHAR(100) ,
    head_of_department VARCHAR(100) ,
);

/* Table 3 - Course */
CREATE TABLE Course (
    course_id INT PRIMARY KEY ,
    course_name VARCHAR(100) ,
    credits INT ,
    department_id INT ,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);
/* Table 4 - Enrollments */
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY ,
    student_id INT ,
    course_id INT ,
    enrollment_date DATE ,
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ,
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
/* Table 5 - Attendance */
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY ,
    student_id INT ,
    course_id INT ,
    attendance_date DATE ,
    status ENUM('present', 'absent') ,
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ,
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
/* Table 6 - Grades */
CREATE TABLE Grades (
    grade_id INT PRIMARY KEY ,
    student_id INT ,
    course_id INT ,
    component_name VARCHAR(100) ,
    marks_obtained INT ,
    total_marks INT ,
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ,
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE INDEX idx_enrollment_student ON Enrollment(student_id);
CREATE INDEX idx_course_department ON Course(department_id);
CREATE INDEX idx_grades_student ON Grades(student_id);
CREATE INDEX idx_attendance_studnet ON attendance(student_id);
CREATE INDEX idx_attendance_course ON attendance(course_id);


