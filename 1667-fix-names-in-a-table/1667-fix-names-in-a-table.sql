# Write your MySQL query statement below
SELECT user_id , 
        concat(
            UPPER(left(name , 1 )) ,lower(substr(name , 2))
        ) as name
FROM Users
order by user_id;