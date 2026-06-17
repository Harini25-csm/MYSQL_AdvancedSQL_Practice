create schema mits;
use mits;
create table student(
stu_id int primary key,
name varchar(20)  not null,
age int
);
insert into student values(319,"Harini",19),(349,"Iqra",20);
desc student;
rename table student to Stu;
desc Stu;
insert into Stu values(315,"Shazia",21);
insert into Stu (stu_id, name) values(311,"xyz");
select name from Stu where age is null;
select*from Stu;
