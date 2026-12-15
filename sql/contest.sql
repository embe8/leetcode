# 1633 Percentage of users attended a contest
# percentage = (count of all users per contest * 100) divided by (total number of all users)
# user COUNT(*) to get total number of rows 

SELECT r.contest_id, ROUND((COUNT(r.user_id) * 100) / (SELECT COUNT(*) from Users), 2) as percentage
FROM Register r
LEFT JOIN Users u
ON r.user_id = u.user_id
GROUP by r.contest_id
ORDER BY percentage DESC, contest_id ASC
