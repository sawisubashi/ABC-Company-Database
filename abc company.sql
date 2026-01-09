create database ABC_Company;
use ABC_Company;
create table department (deptId varchar(20) primary key,deptName varchar(100));
insert into department values ('D1','IT'),('D2','ADMIN'),('D3','HR'),('D4','sales');
select * from department;

create table employee 
(
empNo varchar(10),
empName varchar(100),
address varchar(200),
position varchar(100),
salary double,
Dno varchar(20),
foreign key (Dno) references department (deptId)
);
select * from employee;

insert into employee values ('E1','Kamal','Kandy','Manager',100000,'D1');
insert into employee values ('E2','Peter','Kurunagala','Software Engineer',100000,'D5');

#ALTER 
alter table employee add Email varchar(20);
alter table employee drop Email;
update employee set Email = 'abc@1k' where empNo = 'E1';

select count(empNo) as 'Employee count' from employee;
select max(salary) from employee;
select min(salary) from employee;
select sum(salary) from employee;
select avg(salary) from employee;


