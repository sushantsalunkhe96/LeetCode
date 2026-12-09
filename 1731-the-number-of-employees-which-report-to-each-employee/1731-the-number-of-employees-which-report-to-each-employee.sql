# Write your MySQL query statement below
select e. employee_id, e.name , 
        (select count(*) from Employees e1
        where e1.reports_to=e.employee_id) as reports_count,
        (select round(avg(age)) from Employees e2
        where e2.reports_to=e.employee_id) as average_age 
from Employees e
where e.employee_id in (select reports_to 
                        from Employees
                        where reports_to is not null)
order by e.employee_id;

