# Write your MySQL query statement below
with cte as (
select book_id, borrower_name,return_date,count(book_id) over( partition by book_id) as current_borrowers
from borrowing_records
where return_date is null
),
cte1 as (
select title,author,genre,publication_year,ct.book_id,total_copies,return_date,borrower_name,current_borrowers
from library_books lib
join cte ct
on lib.book_id=ct.book_id)
select distinct book_id, title ,author,genre,publication_year,current_borrowers from cte1 where  total_copies - current_borrowers =0
order by current_borrowers desc , title asc