create database StudentDB;
use StudentDB;
create table Department(
dept_id int primary key,
dept_name varchar(100) NOT NULL UNIQUE
);
create table Student(
student_id int primary key,
FirstName varchar(100) NOT NULL,
age int check(age>=17),
email varchar(100) unique,
dept_id int,
foreign key (dept_id)
references Department(dept_id)
);
create table course(
course_id int primary key,
course_name varchar(50) NOT NULL,
fee decimal(10,2) DEFAULT 0
);
create table Enrollment(
enrollment_id int primary key,
student_id int,
course_id int,
enrollment_date DATE default(current_date),
foreign key(student_id)
references Student(student_id),
foreign key(course_id)
references Course(course_id),
unique(student_id,course_id)
);
insert into Department values
(10,'Computer Science'),
(20,'Information Science'),
(30,'Electronics');
insert into Student values
(101,'Rahul',21,'rahul@gmail.com',10),
(102,'Priya',22,'priya@gmail.com',10),
(103,'Kiran',20,'kiran@gmail.com',10),
(104,'Sneha',21,'sneha@gmail.com',30);
insert into Course values
(1,'Java',5000),
(2,'Python',4000),
(3,'SQL',3000);
insert into Enrollment 
(enrollment_id,student_id,course_id)
values
(1,101,1),
(2,102,3),
(3,102,2),
(4,103,1),
(5,104,3);
select * from Enrollment;
