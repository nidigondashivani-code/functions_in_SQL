create database if not exists employee;
use employee;

create table if not exists employee_data(
emp_id int primary key,
name varchar(50),
department varchar (50),
salary decimal(10,2),
age int
);


INSERT INTO employee_data (emp_id, name, department, salary, age) VALUES
(1, 'Amit', 'HR', 45000, 25),
(2, 'Neha', 'IT', 60000, 30),
(3, 'Raj', 'Finance', 55000, 28),
(4, 'Priya', 'IT', 70000, 32),
(5, 'Karan', 'HR', 48000, 26),
(6, 'Sneha', 'Finance', 52000, 29),
(7, 'Vikas', 'IT', 80000, 35),
(8, 'Anjali', 'Marketing', 40000, 27),
(9, 'Rohit', 'Marketing', 42000, 31),
(10, 'Pooja', 'HR', 51000, 33);

select name ,
salary *12 as annual_salary , 
age% 2 as age_remainder from employee_data;

select
 COUNT(*) as total_employess,
sum(salary) as total_monthlysalary,
MAX(age) as Max_age
from  employee_data;

select 
sum(salary * 12) as annual_salary
from employee_data;


select 
department , count(*) as employee_count,
avg(salary) as Average_salary
from employee_data
GROUP BY  DEPARTMENT 
having avg(salary)<50000;

