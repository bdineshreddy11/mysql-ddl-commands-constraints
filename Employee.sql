create database employee;
show databases;
use employee;
describe employees;
#1 Table creations 	
create table departments ( department_id int primary key , departmant_name varchar(200) unique not null ); 
select * from departments;
create table locations( location_id int auto_increment primary key , location varchar(30) unique not null);
create table employees (
Employee_id int primary key,
employee_name varchar(20) not null ,
gender enum('M','F'),
age INT CHECK (age >= 18),
hire_date Date default (current_date),
designation varchar(100),
department_id int ,
location_id int, 
salary decimal(10,2),
foreign key (department_id) references departments(department_id),
foreign key (location_id) references locations (location_id)
 );

#2 Table Alter
 Alter table employees  add Email varchar(20);
 Alter table employees modify designation varchar(240);
 Alter table employees drop age;
 Alter table employees rename column  hire_date to date_of_joining ;
 
 #3. table rename
 rename table departments to department_info;
 rename table location to locations;
 select * from employees;
 truncate table employees;
 drop table employees;
 show tables;
 drop database employee;