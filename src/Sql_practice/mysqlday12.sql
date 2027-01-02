CREATE DATABASE colleges;
USE colleges;
CREATE TABLE colleges(
    college_id INT PRIMARY KEY AUTO_INCREMENT,
    college_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    state VARCHAR(50),
    established_year INT
);
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    email VARCHAR(100) UNIQUE,
    branch VARCHAR(50),
    semester INT,
    college_id INT,

    FOREIGN KEY (college_id)
    REFERENCES colleges(college_id)
);
USE college;

INSERT INTO colleges
(college_name, city, state, established_year)
VALUES
('Medicaps University', 'Indore', 'Madhya Pradesh', 2000),
('IIT Indore', 'Indore', 'Madhya Pradesh', 2009),
('IIM Indore', 'Indore', 'Madhya Pradesh', 1996),
('DAVV', 'Indore', 'Madhya Pradesh', 1964),
('LNCT University', 'Bhopal', 'Madhya Pradesh', 1994);
INSERT INTO students
(student_name, age, gender, email, branch, semester, college_id)
VALUES
('Rahul Sharma', 21, 'Male', 'rahul@gmail.com', 'CSE', 6, 1),
('Priya Verma', 20, 'Female', 'priya@gmail.com', 'IT', 4, 1),
('Aman Patel', 22, 'Male', 'aman@gmail.com', 'ECE', 8, 2),
('Sneha Jain', 21, 'Female', 'sneha@gmail.com', 'CSE', 6, 3),
('Rohit Singh', 20, 'Male', 'rohit@gmail.com', 'ME', 4, 1),
('Anjali Gupta', 22, 'Female', 'anjali@gmail.com', 'CSE', 8, 4),
('Vikas Yadav', 21, 'Male', 'vikas@gmail.com', 'IT', 6, 5),
('Neha Sharma', 20, 'Female', 'neha@gmail.com', 'CSE', 4, 2);

-- views in sql 
create view students_in_cse as 
select * from students 
where branch = 'cse';

select * from students_in_cse;

-- view with a condition 
select * from students_in_cse where age > 20;

-- update a view (some are updatable)
update students_in_cse 
set age = 24 
where student_id = 4;    -- actual students table gets updated 
select * from students_in_cse;

-- drop a view 
drop view students_in_cse;

-- multiple view and and seeing all the existing views 
create view students_in_cse as 
select * from students 
where branch = 'cse';
create view students_in_it as 
select * from students 
where branch = 'IT';

SHOW FULL TABLES
WHERE TABLE_TYPE = 'VIEW';

-- to show which sql query is used to create that view 
show create view students_in_cse;


--  indexes

create index idx_student_name
on students(student_name);

select * from students 
where student_name = 'Aman patel';

-- types 
--  single column 
create index Idx_student_age 
on students(age);
select * from students where age = 20;


-- unique index 
create unique index Idx_email
on students(email);

select * from students where email= 'priya@gmail.com';

--  composite index
create index Idx_branch_age 
on students(branch,age);
select * from students where branch = 'IT' and age = 20;

-- primary key index alter
-- leftmost prefix rule 

-- view all idex 
show index from students;
-- drop an index\
drop index idx_student_name 
on students;

-- transacrtions 
create table bank_accounts 
(
account_no int primary key 
name varchar(50),
balance  decimal(10,2)

);

insert into bank_accounts 
values
( 101 , 'shriyansh',10000000),
(102 , 'mohid ' , 2000000);


-- lets start a transaction 

start transaction;
update bank_accounts
set balance = balance -10000
where account_no =101;

update bank_accounts
set balance = balance + 10000
where account_no = 102;
commit;
select* from bank_accounts; 

start transaction;
update bank_accounts
set balance = balance -20000
where account_no = 101;

update bank_accounts
set balance = balance + 20000
where account_no = 102;

commit;
select * from bank_accounts;




