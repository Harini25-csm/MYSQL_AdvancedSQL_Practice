use mits;
create table project(
pro_id int primary key,
pro_name varchar(50),
budget decimal(10,2)
);
insert into project values
(1, 'Banking App', 500000),
(2, 'E-Commerce', 800000),
(3, 'ERP System', 600000),
(4, 'CRM Portal', 400000);
select *from project;
