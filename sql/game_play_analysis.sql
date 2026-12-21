# problem is get the percentage of players who logged in the day after their first log in date
# correct solution: 
SELECT ROUND(
    COUNT(DISTINCT player_id) / (SELECT COUNT(DISTINCT player_id) FROM Activity),
    2
) AS fraction
FROM Activity
WHERE (player_id, event_date) IN (
    SELECT player_id, DATE_ADD(MIN(event_date), INTERVAL 1 DAY)
    FROM Activity
    GROUP BY player_id
);

# my first attempt:
select round(count(player_id)) * 100, 2) as fraction
from activity
where (player_id, event_date) in (select player_id, (min(event_date) + 1)
from activity
group by player_id)
