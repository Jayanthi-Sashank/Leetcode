# Write your MySQL query statement below
with cte as (
select user_id,tokens,count(tokens) over(partition by user_id) as prompt_count,round(avg(tokens) over(partition by user_id),2) as avg_tokens
from prompts)
select distinct user_id,prompt_count,avg_tokens from cte where tokens>avg_tokens and prompt_count>=3
order by avg_tokens desc, user_id asc

