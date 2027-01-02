create DATABASE students;
use students;
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT,
    email VARCHAR(100) UNIQUE,
    branch VARCHAR(50),
    marks DECIMAL(5,2)
);
--  here inserted data

INSERT INTO students (name, age, email, branch, marks)
VALUES
('mohid', 21, 'rahul@gmail.com', 'CSE', 85.50),
('shriyansh', 22, 'amit@gmail.com', 'IT', 90.00),
('tanzila', 20, 'priya@gmail.com', 'AIML', 92.50),
('Neha', 21, 'neha@gmail.com', 'CSE', 88.00);
show databases;

select * from students;
select age from students where age >20 ;
select * from students order by age desc;

create database engineeringstudents;
use engineeringstudents;
create table engineeringstudents (
student_id INT primary key ,
name VARCHAR(100) NOT NULL,
age INT,
department VARCHAR(100) );
INSERT INTO engineeringstudents (student_id,name,age,department ) values 
(101 , 'mohid',23,'cse'),
(102 , 'kamal', 21, 'IT'),
(103, 'aman', 22, 'AIML'),
(104,  'shriyansh ', 20 , 'CSE');
select * from engineeringstudents order by age asc;
CREATE DATABASE testing_db;

USE testing_db;

CREATE TABLE test_runs (
    id INT PRIMARY KEY,
    test_name VARCHAR(100) NOT NULL,
    module VARCHAR(50),
    status VARCHAR(10),
    duration_ms INT,
    run_date DATE,

    CHECK (status IN ('PASS', 'FAIL', 'SKIP'))
);
INSERT INTO test_runs
(id, test_name, module, status, duration_ms, run_date)
VALUES
(1, 'verifyLogin', 'Login', 'PASS', 1200, '2026-12-20'),
(2, 'checkLogin', 'Login', 'FAIL', 2500, '2026-12-21'),
(3, 'verifyPassword', 'Login', 'PASS', 1800, '2026-12-22'),
(4, 'addToCart', 'Cart', 'PASS', 1500, '2026-12-23'),
(5, 'verifyCart', 'Cart', 'FAIL', 3000, '2026-12-24'),
(6, 'removeFromCart', 'Cart', 'SKIP', 900, '2026-12-25'),
(7, 'makePayment', 'Payment', 'PASS', 2200, '2026-12-26'),
(8, 'verifyPayment', 'Payment', 'FAIL', 3500, '2026-12-27'),
(9, 'checkRefund', 'Payment', 'PASS', 1100, '2026-12-28'),
(10, 'verifyCheckout', 'Cart', 'SKIP', 2800, '2026-12-29');

SELECT * FROM test_runs where status = 'FAIL' ORDER BY run_date desc;
select  * from test_runs where module in ('login', 'cart') and duration_ms > 2000  ;
select * from test_runs where test_name like 'verify%';
select * from test_runs order by duration_ms desc limit 7,3;
select * from test_runs;
update test_runs set status = 'pass ' where id = 6 and status = 'fail';



