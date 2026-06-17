use mits;
create table employee_project (
    emp_id int,
    pro_id int,
    allocation_percent int,
    primary key (emp_id, pro_id),
    foreign key (emp_id) references emp(emp_id),
    foreign key (pro_id) references project(pro_id)
);
insert into employee_project values
(101, 1, 100),
(102, 1, 50),
(102, 2, 50),
(103, 3, 100),
(104, 2, 100),
(105, 4, 100),
(106, 3, 50),
(106, 4, 50),
(107, 2, 25);
select*from employee_project;
rename table employee_project to emp_pro;# rename table name

