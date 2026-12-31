create database EmployeeDB;
go

use EmployeeDB;
go

create table Employees (
    EmployeeId int primary key identity(1,1),
    EmployeeName varchar(100) not null,
    Department varchar(50) not null,
    Salary decimal(10,2) check (Salary > 0),
    City varchar(50),
    JoiningDate date,
    IsActive bit default 1
);

select * from Employees;

insert into Employees (EmployeeName, Department, Salary, City, JoiningDate)
values
('Rahul', 'IT', 55000, 'Hyderabad', '2023-01-15'),
('Priya', 'HR', 45000, 'Bangalore', '2022-06-10'),
('Ahmed', 'IT', 75000, 'Chennai', '2021-03-20'),
('Sneha', 'Finance', 65000, 'Hyderabad', '2023-08-12'),
('Arjun', 'Sales', 35000, 'Mumbai', '2024-02-18'),
('Ayesha', 'HR', 50000, 'Chennai', '2022-11-25'),
('Kiran', 'IT', 90000, 'Bangalore', '2020-05-14'),
('Divya', 'Finance', 70000, 'Mumbai', '2021-09-30'),
('Rohit', 'Sales', 40000, 'Hyderabad', '2024-01-10'),
('Neha', 'IT', 60000, 'Pune', '2023-07-22');

select * from Employees;

select EmployeeName, Salary from Employees;
select * from Employees where Department = 'IT';
select * from Employees where Salary > 50000;
select * from Employees where City = 'Hyderabad';
select * from Employees where Salary between 40000 and 70000;
select * from Employees where EmployeeName like 'A%';
select * from Employees where Department in ('IT', 'HR');
select * from Employees where JoiningDate > '2023-01-01';
select * from Employees order by Salary desc;
select top 3 * from Employees order by Salary desc;
select distinct Department from Employees;
select * from Employees where Department = 'IT' and Salary > 60000;
select * from Employees where Department <> 'Sales';
select * from Employees where EmployeeName like '%a';

update Employees set Salary = 65000 where EmployeeName = 'Rahul';
update Employees set Salary = Salary * 1.10 where Department = 'IT';
update Employees set City = 'Hyderabad' where EmployeeName = 'Priya';
update Employees set Department = 'Marketing' where EmployeeName = 'Arjun';
update Employees set IsActive = 0 where EmployeeName = 'Rohit';
update Employees set Salary = Salary + 5000 where Salary < 50000;
update Employees set City = 'Bengaluru' where City = 'Bangalore';

select * from Employees;

delete from Employees where EmployeeName = 'Neha';
delete from Employees where IsActive = 0;
delete from Employees where Salary < 45000;
delete from Employees where Department = 'Finance';


select count(*) as TotalEmployees from Employees;
select max(Salary) as HighestSalary, min(Salary) as LowestSalary from Employees;
select avg(Salary) as AverageSalary from Employees;
select sum(Salary) as TotalMonthlySalaryExpenditure from Employees;
select Department, count(*) as EmployeeCount from Employees group by Department;
select Department, avg(Salary) as AverageSalary from Employees group by Department;
select Department, count(*) as EmployeeCount from Employees group by Department having count(*) > 2;
select max(Salary) as SecondHighestSalary from Employees where Salary < (select max(Salary) from Employees);
