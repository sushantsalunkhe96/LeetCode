# Write your MySQL query statement below
SELECT DISTINCT MAX(SALARY) AS "SecondHighestSalary"
FROM EMPLOYEE
WHERE SALARY IN (SELECT MAX(SALARY)
                 FROM EMPLOYEE
                 WHERE SALARY <ANY (SELECT MAX(SALARY)
                                FROM EMPLOYEE
                                ));