# Write your MySQL query statement below
(select u.name as results
from Users u join MovieRating m
on u.user_id = m.user_id 
group by u.user_id
order by count(*) desc , u.name asc limit 1)
union all (
select m1.title as results
from Movies m1 join MovieRating m2 
on m1.movie_id = m2.movie_id
where m2.created_at >= '2020-02-01'
and m2.created_at < '2020-03-01'
group by m1.movie_id , m1.title
order by  avg(rating) desc , m1.title asc limit 1 );
