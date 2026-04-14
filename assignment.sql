create schema nairobi_academy;
 
set search_path = nairobi_academy;

--create STUDENTS table
CREATE TABLE students (
student_id INT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) not null, 
gender VARCHAR(1),
date_of_birth DATE,
class VARCHAR(10),
city VARCHAR(50)
);


--create SUBJECTS table
CREATE TABLE subjects (
subject_id INT PRIMARY KEY,
subject_name VARCHAR(100) NOT NULL unique, 
department VARCHAR(50), 
teacher_name VARCHAR(100),
credits INT
);

--create EXAM_RESULTS table
CREATE TABLE exam_results (
result_id INT PRIMARY KEY,
student_id INT not null,
subject_id INT not null,
marks INT not null,
exam_date DATE,
grade VARCHAR(2)
);

alter table students
add column phone_number VARCHAR(20);

alter table subjects
rename column credits to credit_hours;

alter table students
drop column phone_number;

alter table subjects
rename column credit_hours to credits;


insert into students(student_id,first_name,last_name,gender,date_of_birth,class,city)
values 
	(1,  'Amina',   'Wanjiku', 'F', '2008-03-12', 'Form 3', 'Nairobi'),
	(2,  'Brian',   'Ochieng', 'M', '2007-07-25', 'Form 4', 'Mombasa'),
	(3,  'Cynthia', 'Mutua',   'F', '2008-11-05', 'Form 3', 'Kisumu'),
	(4,  'David',   'Kamau',   'M', '2007-02-18', 'Form 4', 'Nairobi'),
	(5,  'Esther',  'Akinyi',  'F', '2009-06-30', 'Form 2', 'Nakuru'),
	(6,  'Felix',   'Otieno',  'M', '2009-09-14', 'Form 2', 'Eldoret'),
	(7,  'Grace',   'Mwangi',  'F', '2008-01-22', 'Form 3', 'Nairobi'),
	(8,  'Hassan',  'Abdi',    'M', '2007-04-09', 'Form 4', 'Mombasa'),
	(9,  'Ivy',     'Chebet',  'F', '2009-12-01', 'Form 2', 'Nakuru'),
	(10, 'James',   'Kariuki', 'M', '2008-08-17', 'Form 3', 'Nairobi')
	;

insert into subjects(subject_id,subject_name,department,teacher_name,credits)
values 
	(1,  'Mathematics',   'Sciences', 'Mr Njoroge', 4),
	(2,  'English',   'Languages', 'Ms Adhiambo', 3),
	(3,  'Biology',   'Sciences', 'Ms Otieno', 4),
	(4,  'History',   'Humanities', 'Mr Waweru', 3),
	(5,  'Kiswahili',   'Languages', 'Ms Nduta', 3),
	(6,  'Physics',   'Sciences', 'Mr Kamande', 4),
	(7,  'Geography',   'Humanities', 'Ms Chebet', 3),
	(8,  'Chemistry',   'Sciences', 'Ms Muthoni', 4),
	(9,  'Computer Studies',   'Sciences', 'Mr Oduya', 3),
	(10, 'Business Studies',   'Humanities', 'Ms Wangari', 3)
	;

insert into exam_results(result_id,student_id,subject_id,marks,exam_date,grade)
values 
	(1,  1, 1, 78, '2024-03-15', 'B'),
	(2,  1, 2, 85, '2024-03-16', 'A'),
	(3,  2, 1,  92, '2024-03-15', 'A'),
	(4,  2,  3,  55, '2024-03-17', 'C'),
	(5,  3,  2,  49, '2024-03-16', 'D'),
	(6,  3,  4,  71, '2024-03-18', 'B'),
	(7,  4,  1,  88, '2024-03-15', 'A'),
	(8,  4,  6,  63, '2024-03-19', 'C'),
	(9,  5,  5,  39, '2024-03-20', 'F'),
	(10, 6,  9, 95, '2024-03-21', 'A');

select*from exam_results;
select*from subjects;
select*from students;

update students
set city = 'Nairobi'
where student_id = 5;

update exam_results
set marks = 59
where result_id = 5;

DELETE exam_results
where result_id = 9;

--Querying the Data (Filtering with WHERE)

 select * from students
 where class = 'Form 4';
 
  select * from subjects
 where department = 'Sciences';
  
  
  select marks from exam_results
where marks >= 70;

select student_id from students
where gender = 'F';

select student_id from students
where class = 'Form 3' and city = 'Nairobi';

select student_id from students
where class = 'Form 2' or class = 'Form 4' ;

--PART2 - BETWEEN, IN/NOT IN, LIKE, COUNT, and CASE WHEN
select marks 
from exam_results
where marks >= 50 and marks <= 80;


select exam_date 
from exam_results
where exam_date >= '2024-03-15' and exam_date <= '2024-03-18';
-- Students who live in Nairobi, Mombasa, or Kisumu - using IN
select student_id, city
from students 
where city in ('Kisumu', 'Nairobi', 'Mombasa');
-- Students NOT in Form 2 or Form 3 - using NOT IN
select student_id, class
from students 
where class not in ('Form 2', 'Form 3');

-- Students whose first name starts with 'A' or 'E' - using LIKE 
SELECT * 
FROM students
WHERE first_name LIKE 'A%'
   OR first_name LIKE 'E%';

-- Subjects whose name contains the word 'Studies'
SELECT * 
FROM subjects
WHERE subject_name LIKE '%Studies%';

-- -------------------COUNT----------------------------
-- How many students are currently in Form 3?
SELECT COUNT(*) AS form3_students
FROM students
WHERE class = 'Form 3';

-- How many exam results have a mark of 70 or above?
SELECT COUNT(*) AS high_scorers
FROM exam_results
WHERE marks >= 70;

-- -------------------CASE WHEN-------------------------
-- Label each exam result as Distinction, Merit, Pass, or Fail
SELECT
    result_id,
    student_id,
    marks,
    CASE
        WHEN marks >= 80 THEN 'Distinction'
        WHEN marks >= 60 THEN 'Merit'
        WHEN marks >= 40 THEN 'Pass'
        ELSE 'Fail'
    END AS performance
FROM exam_results;


-- Label each student as Senior or Junior, show name, class, and level
SELECT
    first_name,
    last_name,
    class,
    CASE
        WHEN class IN ('Form 3', 'Form 4') THEN 'Senior'
        ELSE 'Junior'
    END AS student_level
FROM students;