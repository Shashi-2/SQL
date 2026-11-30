create database learning

create table Employees
(
	id int identity(1,1),
	name varchar(30),
	department varchar(40),
	salary decimal(10,2),
	joining_date  date
);

select * from dbo.Employees

insert into Employees(name,department,salary,joining_date)
values('a','IT',500000,'2025-11-25'),
('b','CS',400000,'2025-12-24'),
('c','EC',200000,'2025-01-23'),
('d','EE',300000,'2025-02-24'),
('e','HR',700000,'2025-06-25'),
('f','sales',800000,'2025-05-21'),
('g','finance',500000,'2025-10-24'),
('h','HR',600000,'2025-07-23'),
('i','CS',700000,'2025-08-25'),
('j','IT',300000,'2025-12-24'),
('k','CIVIL',500000,'2025-11-25');


select department,joining_date from dbo.Employees

--comparison operator
select * from dbo.Employees where department = 'HR'

select * from dbo.Employees where salary > 500000

select * from dbo.Employees where salary <400000

select * from dbo.Employees where department = 'CS'

select name,salary from dbo.Employees where salary =700000

--logical operators

select * from dbo.Employees where department = 'IT' and salary > 400000

select * from dbo.Employees where department = 'HR' or department ='CS'

select * from dbo.Employees where salary > 300000 and salary < 700000

select * from dbo.Employees where department = 'IT' or salary >600000

select * from dbo.Employees where department = 'CS' and salary >500000



select * from dbo.Employees where department in ('IT','HR','CS')

select * from dbo.Employees where salary between 400000 and 700000

select * from dbo.Employees where department in ('IT','CS','EC') and salary >300000

select * from dbo.Employees where department not in ('HR','IT')

select * from dbo.Employees where department in ('HR','IT') and salary >= 500000

--like keyword

select * from dbo.Employees where department like '%l%'


select * from dbo.Employees where department like '%l'


select * from dbo.Employees where department like 'l%'


select * from dbo.Employees where department like 'c%'

select * from dbo.Employees where department like  '%s'

select * from dbo.Employees where department like '%a%'

--order by keyword


select * from dbo.Employees order by salary asc

select * from dbo.Employees order by salary asc,id desc

select * from dbo.Employees order by joining_date asc

select * from dbo.Employees where salary > 400000 order by salary desc

--distinct keyword

select distinct department from dbo.Employees

select * from dbo.Employees where salary between 300000 and 700000 order by salary asc

select * from dbo.Employees where department in('IT','HR','finance') order by joining_date asc

select * from dbo.Employees where name like '%a%' order by name asc

select name,department,salary from dbo.Employees where salary > 400000 order by salary desc 

--Creating new table for primary constraint

create table dbo.student(
	studentid int primary key,
	studentname varchar(30),
	course varchar(40),
	age int
)

select * from dbo.student 

insert into dbo.student (studentid,studentname,course,age)
values
(101,'Aman','Linux',20),
(102,'Bharat','Sql',20),
(103,'Chirag','Cloud',20),
(104,'Dhruv','Ansible',20),
(105,'Emran','Python',20)
;

--checking the voilation of primary key
insert into dbo.student (studentid,studentname,course,age)
values
(101,'Farhan','C Lang',24);

insert into dbo.student (studentid,studentname,course,age)
values
(null,'Gopal','java',25);


--practicing for NOT NULL constraint

create table dbo.student_demo(
	studentid int primary key,
	studentname varchar(20) not null,
	course varchar(30),
	age int 
);


insert into dbo.student_demo(studentid,studentname,course,age)
values
(101,'Rohan','C++',24),
(102,'Ashay','linux',22),
(103,'Ashutosh','gcp',23),
(104,'Karan','C#',25);
select * from dbo.student_demo

insert into dbo.student_demo(studentid,studentname,course,age)
values
(105,NULL,'python',24);

insert into dbo.student_demo(studentid,studentname,course,age)
values
(105,'Rohit',null,null);

insert into dbo.student_demo(studentid,studentname,course,age)
values
(106,'Raman','sql',25),
(107,'Raman','unix',26);


--UNIQUE constraint

create table dbo.uniquestudent
(studentid int primary key,
studentname varchar(20) not null,
email varchar(40) unique,
course varchar(30)
);

insert into dbo.uniquestudent(studentid,studentname,email,course)
values
(01,'Raj','raj123@gmail.com','CS'),
(02,'Shashi','shashi123@gmail.com','IT'),
(03,'Gohan','gohan123@gmail.com','EC'),
(04,'Ronny','ronny123@gmail.com','FS')
;
insert into dbo.uniquestudent(studentid,studentname,email,course)
values
(05,'Raam','raj123@gmail.com','CS');

insert into dbo.uniquestudent(studentid,studentname,email,course)
values
(05,'Raam','raam123@gmail.com','CS');


insert into dbo.uniquestudent(studentid,studentname,email,course)
values
(06,'Raam','kishan123@gmail.com','CS');

select * from dbo.uniquestudent

--DEFAULT constraint

create table defaultstudent(
	studentid int primary key,
	studentname varchar(20) not null,
	country varchar(30) default 'INDIA',
	course varchar(30)
	);

insert into defaultstudent(studentid,studentname,course)
values
(1,'Raj','btech'),
(2,'Abhishek', 'bsc');

select * from defaultstudent

insert into defaultstudent(studentid,studentname,country,course)
values
(3,'raman','Canada','btech');


insert into defaultstudent(studentid,studentname,country,course)
values
(4,'karan',default,'btech'),(5,'rohit',null,'btech');


--Check constraint

create table checkstudent(
studentid int primary key,
studentname varchar(30) not null,
age int check (age >=18),
marks int check (marks between 0 and 100)
);

insert into checkstudent(studentid,studentname,age,marks)
values(01,'Rahul',22,85),(02,'Aman',20,90);


insert into checkstudent(studentid,studentname,age,marks)
values(03,'Karan',16,92);
insert into checkstudent(studentid,studentname,age,marks)
values(03,'Karan',19,102);

insert into checkstudent(studentid,studentname,age,marks)
values(03,'Shashi',25,95);

select * from checkstudent

insert into checkstudent(studentid,studentname,age,marks)
values(04,'Shas',null,95);

--parent table ...Foraign key constraint

create table department(deptid int primary key,deptname varchar(20) not null)

insert into department(deptid,deptname)
values(1,'IT'),(2,'CS'),(3,'Finance');

select * from department



create table detailsemployee(
	emp_id int primary key,
	emp_name varchar(50),
	deptid int,
	foreign key (deptid)
	references  department(deptid)
);

insert into detailsemployee(emp_id,emp_name,deptid)
values(101,'Rahul',1),
(102,'Nitin',2);

select * from detailsemployee


--Aggregate function --count()  -- counting function ....* is for counting row

select count(*) from department

--for temporary name --alias name  we use AS

select count(*) as totalemployee from department

insert into detailsemployee(emp_id,emp_name,deptid)
values(107,null,3),
(108,'Rohan',null);

select count(emp_name) from detailsemployee

select count(deptid) from detailsemployee
select * from detailsemployee

--SUM() operator

select sum(salary) from Employees 

select sum(salary) from Employees  where department = ( 'HR')


select sum(salary) from dbo.Employees  where salary > 500000;

select * from Employees

select sum(salary) from Employees where department in('IT','CS');


--average of numbers

select avg(salary) from Employees

select avg(salary) from Employees where department ='HR'


select avg(salary) from Employees where department in('IT', 'CS'); 

select avg(salary) from Employees where salary > 500000;

select avg(salary) from Employees where salary between 300000 and 700000;

-- MIN() and MAX()

select min(salary) from Employees


select max(salary) from Employees


select min(salary) from Employees where department = 'CS'


select max(salary) from Employees where department in('IT','HR');


select min(salary) from Employees where salary >300000;



--combining all 5 aggregate functions

select count(*) as totalcount,
		sum(salary) as total,
		avg(salary) as Avgsal,
		min(salary) as minsalary,
		max(salary) as maxsalary
from Employees where department = 'HR';



--Group by --aggregate function  for each similer value 

select department,count(*) as total
from employees
group by department

select salary,sum(salary) as Inde_dep_sal_sum
from Employees
group by salary

select salary,avg(salary) as avgsalary
from Employees
group by salary


select salary,max(salary) as maxsal,min(salary)  as minsal
from Employees
group by salary


select department ,count(*) as total
from Employees 
group by department
order by total desc;

--HAVING is used to filter groups created by GROUP BY

select department ,count (*) dept
from Employees
group by department
having count(*) >1;

select department ,sum(salary) total
from Employees
group by department
having sum(salary) >800000 ;

select department,avg(salary) as avgsal
from Employees
group by department
having avg(salary)>400000;

select department ,count(*) as employee
from Employees 
where salary >300000
group by department
having count(*)>1;

--WHERE: Selects employees earning more than 300000.
--GROUP BY: Groups the filtered employees by department.
--HAVING: Keeps only departments with more than one employee.


--GROUP BY with Multiple Columns

--Count employees based on department and salary.
select department,salary,count(*) as total 
from Employees
group by department,salary


select * from Employees

--Find the total salary based on department and joining date.
select department,joining_date,sum(salary) as totalsalary 
from Employees
group by  department,joining_date

--Find the maximum salary for each department and joining date.
select department ,joining_date,max(salary) as maxsalary
from Employees
group by department,joining_date

--1. Display department and salary combinations having more than one employee.

select department,salary,count(*) as employee
from Employees
group by department,salary
having count(*) >1;
