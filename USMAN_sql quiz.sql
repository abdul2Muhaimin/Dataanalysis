/*Write a SQL query to display all employees.*/
select *
from employees;
/* Write a SQL query to display employees with salary greater than 50,000.*/
select *
from employees
where salary > 50000;
/*Write a SQL query to display employee names and departments only.*/
select employees.emp_name,
departments.department_name
from employees
join departments on employees.department_id = departments.department_id;
/*Write a SQL query to sort employees by salary in descending order.*/
select *
from employees
order by salary desc; 
/*Write a SQL query to count the total number of employees. */
select 
count(*)
from employees;
/*Write a query to display employee name, salary, and department name.*/
select emp_name,
salary,
departments.department_name
from employees
join departments on employees.department_id=departments.department_id;
/*Write a query to show all employees and their project names.*/
select *,
project_name
from employees
join projects on employees.emp_id=projects.emp_id;
/*Write a query to display employees sorted by department_id and salary.*/
select *
from employees
order by department_id,
salary;
/*Write a query to display the top 5 highest paid employees.*/
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 5;
/*Write a query to display department name and number of employees in each department.*/
select d.department_name,
count(employees.emp_id) as numofemp
from departments d
join employees on d.department_id=employees.department_id
group by d.department_name;
