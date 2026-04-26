# DBMS MINI PROJECT - STUDENT MANAGEMENT SYSTEM
## Complete Project Report

---

## 📋 TABLE OF CONTENTS
1. Project Overview
2. Problem Statement & Objective
3. Database Design
4. Sample Data
5. Queries Explanation
6. How to Use the Project
7. Key Features
8. Team Presentation Points

---

## 1. PROJECT OVERVIEW

### What is this project about?
This is a **Student Management System** built using a **Database Management System (DBMS)**. The project demonstrates how a real college or school can manage student information, track attendance, and record grades all in one organized database.

### Why did we create this?
In colleges and schools, there are hundreds of students taking multiple courses. Keeping track of:
- Which students are enrolled in which courses
- Whether students are attending classes or not
- What marks students got in different exams

...becomes very difficult without a good system. That's why we created this database project to show how all this information can be stored, organized, and retrieved easily.

### Technology Used
- **Database Type**: Relational Database (MySQL/SQL)
- **Main Files**: 
  - `schema1.sql` - Database structure
  - `data1.sql` - Sample student data
  - `queries1.sql` - Reports and analysis

---

## 2. PROBLEM STATEMENT & OBJECTIVE

### The Problem
A school has:
- 50 students
- 6 different courses being offered
- Need to track attendance of students
- Need to store and calculate grades
- Need to generate reports on student performance

Manual tracking (using Excel or notebooks) is:
- **Error-prone** - Easy to make mistakes
- **Time-consuming** - Takes a lot of time
- **Inefficient** - Hard to find information quickly
- **Not scalable** - Can't handle many students

### Our Solution
We built a **structured database system** that:
- ✅ Stores all information in organized tables
- ✅ Makes it easy to retrieve any information in seconds
- ✅ Prevents data duplication
- ✅ Ensures data accuracy
- ✅ Can handle as many students as needed

---

## 3. DATABASE DESIGN

### What is a Database Schema?
A **schema** is like the blueprint of a building. It defines:
- What tables (containers) we need
- What information goes in each table
- How tables are connected to each other

### Our Database Tables

#### **TABLE 1: STUDENTS**
Stores information about all students

| Column | What it stores |
|--------|-------|
| student_id | Unique number for each student (1-50) |
| first_name | Student's first name |
| last_name | Student's last name |
| email | Student's email address |
| enrollment_date | When they enrolled (2026-10-01) |

**Example Data:**
```
student_id=1, name=Aarav Sharma, email=aarav.sharma@gmail.com
student_id=2, name=Ananya Patel, email=ananya.patel@gmail.com
...
student_id=50, name=Rahul Kumar, email=rahul.kumar@gmail.com
```

---

#### **TABLE 2: DEPARTMENTS**
Stores information about different academic departments

| Column | What it stores |
|--------|-------|
| department_id | Unique ID for each department |
| department_name | Name of the department (e.g., Artificial Intelligence) |
| head_of_department | Name of the department head |

**Example:**
```
Department 7: Artificial Intelligence, headed by Dr. Sameer Shah
```

---

#### **TABLE 3: COURSES**
Stores information about courses offered

| Column | What it stores |
|--------|-------|
| course_id | Unique ID for each course (1-6) |
| course_name | Name of the course |
| credits | How many credit points the course is worth |
| department_id | Which department offers this course |

**Example Courses:**
```
1. Data Science (4 credits) - Artificial Intelligence Department
2. DBMS (4 credits) - Artificial Intelligence Department
3. Embedded Systems (4 credits) - Artificial Intelligence Department
4. STATS (4 credits) - Artificial Intelligence Department
5. OE (3 credits) - Artificial Intelligence Department
6. EVS (3 credits) - Artificial Intelligence Department
```

---

#### **TABLE 4: ENROLLMENT**
Records which students are enrolled in which courses

| Column | What it stores |
|--------|-------|
| enrollment_id | Unique ID for each enrollment (1-300) |
| student_id | Which student is enrolled |
| course_id | Which course they're enrolled in |
| enrollment_date | When they enrolled (2026-10-01) |

**Why this table?**
Because one student takes multiple courses, and one course has multiple students. This table connects them together.

**Example:**
```
Aarav (student_id=1) is enrolled in:
- Data Science (course_id=1)
- DBMS (course_id=2)
- Embedded Systems (course_id=3)
- STATS (course_id=4)
- OE (course_id=5)
- EVS (course_id=6)
```

**Total Enrollments: 50 students × 6 courses = 300 enrollments**

---

#### **TABLE 5: ATTENDANCE**
Records whether each student attended each class

| Column | What it stores |
|--------|-------|
| attendance_id | Unique ID (1-1500) |
| student_id | Which student |
| course_id | Which course |
| attendance_date | What date (Oct 2-6, 2026) |
| status | Was student present or absent? |

**Why this table?**
To track if students are actually attending classes. This is important because attendance affects grades and shows student commitment.

**Example:**
```
attendance_id=1: Aarav (student 1) was PRESENT in Data Science on Oct 2
attendance_id=2: Aarav (student 1) was PRESENT in DBMS on Oct 2
attendance_id=3: Aarav (student 1) was PRESENT in Embedded Systems on Oct 2
...
```

**Total Attendance Records: 50 students × 6 courses × 5 days = 1,500 records**

**Attendance Status Breakdown:**
- Approximately 70% of records show "present"
- Approximately 30% of records show "absent"
(This makes the data realistic - not every student attends every class)

---

#### **TABLE 6: GRADES**
Stores the marks (grades) that students received

| Column | What it stores |
|--------|-------|
| grade_id | Unique ID (1-600) |
| student_id | Which student got this grade |
| course_id | Which course the grade is for |
| component_name | Type of assessment (Internal or Written Exam) |
| marks_obtained | Marks the student actually got |
| total_marks | Total marks possible for that component |

**Why split into components?**
Our college follows a system where:
- **Internal Assessment**: 30 marks (assignments, quizzes, participation)
- **Written Exam**: 70 marks (final exam)
- **Total**: 100 marks

This helps to see if a student is good at continuous evaluation or better at final exams.

**Example:**
```
Grade for Aarav (student 1) in Data Science (course 1):
- Internal Assessment: 25 out of 30 marks
- Written Exam: 65 out of 70 marks
- Total: 90 out of 100 marks (90%)
```

**Total Grade Records: 50 students × 6 courses × 2 components = 600 records**

---

### How are these tables connected?

Think of it like a family tree:

```
STUDENTS
   ↓ (enrolls in)
ENROLLMENT ← (links to)
   ↑                 ↓ (takes exams)
   ├─ COURSES ← (offered by) DEPARTMENTS
   │
   ├─ ATTENDANCE (tracks which students attend which courses)
   └─ GRADES (records marks for students in courses)
```

---

## 4. SAMPLE DATA SUMMARY

### Numbers in our database:

| Table | Number of Records | Details |
|-------|------------------|---------|
| Students | 50 | All students from student_id 1 to 50 |
| Departments | 9 | Different academic departments |
| Courses | 6 | All from Artificial Intelligence department |
| Enrollment | 300 | Each of 50 students × 6 courses |
| Attendance | 1,500 | 50 students × 6 courses × 5 days |
| Grades | 600 | 50 students × 6 courses × 2 components |
| **TOTAL** | **2,459** | **Complete sample dataset** |

### Data Characteristics:

**Attendance Data:**
- Date Range: October 2-6, 2026 (5 days)
- Status: Each day, each student has status for each course
- Randomization: ~70% present, ~30% absent (realistic)

**Grades Data:**
- Internal Assessment: Marks range from 0-30 (randomly generated)
- Written Exam: Marks range from 0-70 (randomly generated)
- Each component is independent per course

---

## 5. QUERIES EXPLANATION

### What are Queries?
A **query** is a request for information from the database. It's like asking the database: "Give me all students who attended more than 70% of classes in Data Science course."

Instead of manually going through 1,500 attendance records, the database can answer in a second!

### Our 10 Main Queries (divided into 3 categories)

---

### **CATEGORY 1: ATTENDANCE REPORTING**

#### **Query 1: All student attendance records**
```sql
Shows every time a student attended (or didn't attend) a class
```
**What it tells us:**
- Complete attendance history of every student
- When they attended and when they were absent

**Example Output:**
```
student_id=1, student_name=Aarav Sharma, date=2026-10-02, status=present
student_id=1, student_name=Aarav Sharma, date=2026-10-02, status=present
student_id=1, student_name=Aarav Sharma, date=2026-10-02, status=present
...
```

---

#### **Query 2: Count present and absent for each student**
```sql
Shows total number of classes attended vs missed for each student
```
**What it tells us:**
- Who attended the most classes? Who missed the most?
- Quick overview of each student's attendance

**Example Output:**
```
student_id=1, name=Aarav Sharma, present=28, absent=2
student_id=2, name=Ananya Patel, present=25, absent=5
student_id=3, name=Arjun Verma, present=27, absent=3
...
```

---

#### **Query 3: Daily attendance summary**
```sql
Shows on each day, how many students were present and how many were absent
```
**What it tells us:**
- Which day had the best attendance?
- Which day had the worst attendance?
- Overall class attendance trend

**Example Output:**
```
date=2026-10-02, present=213, absent=87
date=2026-10-03, present=208, absent=92
date=2026-10-04, present=215, absent=85
...
```

---

### **CATEGORY 2: GRADE CALCULATION**

#### **Query 4: All student grades with components**
```sql
Shows every grade record with the component type (Internal or Written)
```
**What it tells us:**
- What marks did each student get in each component?
- Complete grade breakdown

**Example Output:**
```
student_id=1, name=Aarav Sharma, course=Data Science, component=Internal Assessment, marks=25/30
student_id=1, name=Aarav Sharma, course=Data Science, component=Written Exam, marks=65/70
student_id=1, name=Aarav Sharma, course=DBMS, component=Internal Assessment, marks=28/30
...
```

---

#### **Query 5: Total marks per student per course**
```sql
Combines internal and written marks to show total for each student in each course
```
**What it tells us:**
- What's the total score of each student in each course?
- Easy to see who's doing well in which courses

**Example Output:**
```
student_id=1, name=Aarav Sharma, course=Data Science, total_marks=90, max_marks=100
student_id=1, name=Aarav Sharma, course=DBMS, total_marks=85, max_marks=100
student_id=2, name=Ananya Patel, course=Data Science, total_marks=78, max_marks=100
...
```

---

#### **Query 6: Average marks by component type**
```sql
Shows average marks that all students got in Internal Assessment and Written Exam
```
**What it tells us:**
- On average, how hard is the Internal Assessment? (avg marks out of 30)
- On average, how hard is the Written Exam? (avg marks out of 70)
- Helps identify if one component is harder than the other

**Example Output:**
```
component=Internal Assessment, average_marks=15.5, min=2, max=30
component=Written Exam, average_marks=40.3, min=5, max=70
```

---

### **CATEGORY 3: PERFORMANCE ANALYSIS**

#### **Query 7: Performance scorecard by course**
```sql
Shows percentage score for each student in each course
```
**What it tells us:**
- What percentage did each student get in each course?
- Easy to compare performance across courses

**Example Output:**
```
student_id=1, name=Aarav Sharma, course=Data Science, percentage=90%
student_id=1, name=Aarav Sharma, course=DBMS, percentage=85%
student_id=1, name=Aarav Sharma, course=Embedded Systems, percentage=88%
```

---

#### **Query 8: Top 5 performing students**
```sql
Shows the 5 students with the highest total marks across all courses
```
**What it tells us:**
- Who are the best students?
- What were their total marks?

**Example Output:**
```
Rank 1: Aarav Sharma (total_marks=500)
Rank 2: Ananya Patel (total_marks=485)
Rank 3: Arjun Verma (total_marks=480)
Rank 4: Divya Gupta (total_marks=475)
Rank 5: Esha Reddy (total_marks=470)
```

---

#### **Query 9: Bottom 5 performing students**
```sql
Shows the 5 students with the lowest total marks across all courses
```
**What it tells us:**
- Who are struggling the most?
- Helps identify students who need extra support

**Example Output:**
```
Rank 1: Student X (total_marks=280)
Rank 2: Student Y (total_marks=295)
Rank 3: Student Z (total_marks=310)
```

---

#### **Query 10: Average performance per course**
```sql
Shows the average marks all students got in each course
```
**What it tells us:**
- Which courses are easiest? (highest average)
- Which courses are hardest? (lowest average)
- Course difficulty comparison

**Example Output:**
```
course=Data Science, average_marks=55, students_graded=50
course=DBMS, average_marks=48, students_graded=50
course=Embedded Systems, average_marks=60, students_graded=50
```

---

## 6. HOW TO USE THE PROJECT

### Step 1: Set up the Database

**Open your SQL client (MySQL Workbench, phpMyAdmin, or similar)**

### Step 2: Create the Database Structure
```
Run schema1.sql
```
This will create all 6 tables with their relationships and indexes.

### Step 3: Insert Sample Data
```
Run data1.sql
```
This will populate all tables with 2,459 sample records.

### Step 4: Run the Queries
```
Run individual queries from queries1.sql
```

Each query can be run separately to get different reports.

---

## 7. KEY FEATURES OF THE PROJECT

### 1. **Data Integrity**
- All student IDs are unique (no duplicates)
- All enrollments have valid student and course IDs
- No orphaned records (every attendance has a valid student and course)
- Primary keys and foreign keys ensure data consistency

### 2. **Data Normalization**
- Data is organized to prevent duplication
- Each piece of information is stored only once
- Makes updating information easy and safe

### 3. **Realistic Sample Data**
- 50 students with realistic names and emails
- 5 days of attendance (not months of data - but enough to demonstrate)
- Randomized attendance patterns (not everyone present every day)
- Random grades (not perfect scores - realistic distribution)

### 4. **Useful Reports**
- Attendance reports for tracking student engagement
- Grade reports for academic performance
- Performance analysis for identifying top and struggling students
- Combined reports to see correlation between attendance and grades

### 5. **Easy to Expand**
- Structure supports adding more students, courses, or dates
- No code changes needed to scale up
- Database can handle thousands of records

---

## 8. TEAM PRESENTATION POINTS

### What to explain to the Teacher:

#### **Point 1: Database Design**
*"We designed 6 interconnected tables to store all student-related information. This prevents data duplication and ensures consistency."*

Show the relationship diagram (6 tables connected).

#### **Point 2: Sample Data**
*"We created 2,459 sample records across 6 tables to demonstrate how the system works with realistic data."*

Show the numbers: 50 students × 6 courses, 5 days of attendance, 2 grade components.

#### **Point 3: Practical Queries**
*"We wrote 10 important queries that a school would actually use to manage students and generate reports."*

Run a few queries live to show results.

#### **Point 4: Real-world Application**
*"This system can be used in any school or college to manage thousands of students without errors or delays."*

#### **Point 5: Scalability**
*"The database design is scalable. You could add more students, courses, or semesters without changing the structure."*

---

### Demo Script for Presentation

**Opening:**
"This is a Student Management System built using a relational database. It helps schools manage student enrollments, attendance, and grades automatically."

**Show the tables:**
1. Students table (50 students)
2. Courses table (6 courses)
3. Enrollment table (300 records linking students to courses)
4. Attendance table (1,500 attendance records for 5 days)
5. Grades table (600 grade records with 2 components)

**Run live queries:**

**Query 1 - Show attendance count:**
"This query shows how many classes each student attended. We can see that [Student A] attended 28 classes and was absent only 2 times."

**Query 2 - Show top performers:**
"This query shows the top 5 performing students. [Student name] is at the top with [marks] total marks."

**Query 3 - Show bottom performers:**
"This query identifies struggling students who might need extra support."

**Closing:**
"All of this is automated. A teacher just has to run these queries to get reports instantly, instead of manually checking attendance sheets and grade books."

---

## 9. TECHNICAL DETAILS FOR DEVELOPERS

### Database Statistics:
- Total Tables: 6
- Total Records: 2,459
- Total Indexes: 5
- Foreign Key Relationships: 8

### Data Characteristics:
- Date Range: October 1-6, 2026
- Students: 50
- Courses: 6
- Departments: 9
- Attendance Records per Day: 300 (50 students × 6 courses)
- Internal Assessment Marks: 0-30
- Written Exam Marks: 0-70

### Constraints & Rules:
1. Each student can only enroll once per course
2. Attendance status must be either 'present' or 'absent'
3. Marks cannot exceed total marks
4. All dates are consistent (enrollment before attendance)

---

## 10. FILES IN THIS PROJECT

### Files you'll receive:
1. **schema1.sql** - Database structure (create all tables)
2. **data1.sql** - Sample data (populate all tables)
3. **queries1.sql** - 10 queries for reports and analysis
4. **PROJECT_REPORT.md** - This document (explanation and guide)

### How to use:
1. First run: `schema1.sql`
2. Then run: `data1.sql`
3. Finally run: Any query from `queries1.sql`

---

## 11. CONCLUSION

This project demonstrates:
✅ Proper database design with normalized tables
✅ Realistic sample data with 2,459 records
✅ Practical queries that solve real-world problems
✅ Data integrity and consistency
✅ Scalable structure for future growth

The system is ready to be presented to the teacher as a complete, working DBMS mini project that shows understanding of database concepts and SQL queries.

---

**Created by: [Your Team Name]**
**Date: October 2026**
**Project Status: Complete and Ready for Presentation** ✅

---
