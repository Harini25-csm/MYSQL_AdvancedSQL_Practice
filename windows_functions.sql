#windows functions
use mits;
select emp_id,emp_name, row_number() over( order by emp_id,emp_name) as 'empwf' from emp;
select emp.*, row_number() over( order by salary desc) as 'empwf' from emp;
select emp.*, row_number() over( partition by dept_id order by salary desc) as 'empwf' from emp;
select*from( select emp.*, row_number() over( partition by dept_id order by salary desc) 
rn from emp)t where rn=1;
select emp_id,emp_name,salary, dense_rank() over(partition by dept_id order by salary asc) as rank_no from emp; 
select*from(select *, dense_rank() over(order by salary desc) rn from emp)t where rn=2; 
select emp.*,rank() over(partition by dept_id order by dept_id asc) as rank_no from emp; 
select emp.*,rank() over(partition by dept_id order by salary desc) as rank_no from emp; 
select emp.*,rank() over(order by salary asc) as rank_no from emp; 
select*from(select *, rank() over(order by salary desc)as rn from emp)t where rn=2; 
select emp.*,lag(salary,2) over(order by salary desc) as "row" from emp; 
select emp.*,lead(salary,3) over(order by salary desc) as 'row' from emp; 
select emp.*,lag(salary,2) over(partition by dept_id order by salary desc) as "row" from emp; 
select emp.*,lead(salary,3) over(partition by dept_id order by salary desc) as 'row' from emp; 
select emp.*,salary- lead(salary) over(order by salary desc) as 'row' from emp; 