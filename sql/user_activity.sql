# 1141. User Activity for the Past 30 Days I
# Easy (Sorting and Grouping)

SELECT activity_date as day, COUNT(DISTINCT user_id) as active_users
FROM Activity
WHERE activity_date BETWEEN DATE_SUB('2019-07-27', INTERVAL 30 DAY) AND '2019-07-27'
GROUP by activity_date

# DATE_SUB is subtract date from <first_arg>, <value to subtract> which is INTERVAL <30> DAY
# INTERVAL 29 is more correct (?)
# can also use WHERE activity_date > "2019-06-2027" AND acvitiy date <= "2019-07-27"
