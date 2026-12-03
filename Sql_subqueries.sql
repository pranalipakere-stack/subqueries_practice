use employees;
select * from employees;
select * from titles;

select emp_no,first_name,
last_name from employees 
where emp_no in(
select emp_no 
from titles 
where title = "Senior Engineer");

select emp_no, first_name, last_name
from employees
where emp_no in (
select de.emp_no
from dept_emp de
inner join departments d
on de.dept_no = d.dept_no
where d.dept_name = 'Development');

select emp_no,first_name,
last_name from employees 
where emp_no in(
select emp_no from titles 
where title = "Engineer");

select emp_no,first_name,last_name
from employees 
where emp_no in(
select de.emp_no 
from dept_emp de
inner join departments d 
on de.dept_no = d.dept_no
where d.dept_name = "Sales");

select emp_no,first_name,
last_name from employees
where emp_no not in(
select emp_no 
from dept_manager);

select emp_no,first_name,
last_name from employees
where emp_no not in(
select emp_no from titles 
where title = "Senior Engineer");

select emp_no,first_name,
last_name from employees
where emp_no in(
select de.emp_no 
from dept_emp de
inner join departments d
on de.dept_no = d.dept_no 
where d.dept_name = 'Sales' or d.dept_name = 'Development');

select emp_no,salary 
from salaries 
where salary > all(
select salary
from salaries 
where emp_no = 10001);

select emp_no,salary 
from salaries 
where salary > any(
select salary
from salaries 
where emp_no = 10001);

select e.emp_no,e.first_name,
e.last_name from employees e
where exists (
select 1  from 
salaries s
where s.emp_no = e.emp_no );

select e.emp_no,e.first_name,
e.last_name from employees e
where not exists (
select salary  from 
salaries s
where s.emp_no = e.emp_no );

select d.dept_no,d.dept_name
from departments d
where not exists(
select de.emp_no from dept_emp de
where de.dept_no = d.dept_no);

select emp_no,salary 
from salaries 
where salary > (select 
avg(salary) from salaries);

select emp_no,salary 
from salaries 
where salary =(select 
min(salary) from salaries);

select emp_no,first_name,
last_name from employees
where emp_no in(
select de.emp_no from departments d
inner join dept_emp de
on de.dept_no = d.dept_no 
where d.dept_name = "Customer Service");

select emp_no,salary 
from salaries 
where salary > all (select 
salary from salaries 
where emp_no = 10005);

select emp_no, salary
from salaries
where emp_no in (
select emp_no from titles
where title = 'Senior Engineer')
and salary > (
select avg(salary)from salaries);

select emp_no, first_name, last_name
from employees
where emp_no not in (
select de.emp_no
from dept_emp de
inner join departments d
on de.dept_no = d.dept_no
where d.dept_name = 'Sales');

select emp_no, salary
from salaries
where salary = (
select max(salary)from salaries);

select e.emp_no, e.first_name, e.last_name
from employees e
where exists (
select 1
from titles t
where t.emp_no = e.emp_no
);
