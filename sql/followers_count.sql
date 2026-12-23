# easy difficulty
# given Followers tabl with rows user_id and follower_id,
# return the number of followers each user have, order by user_id ascending

SELECT class
FROM Courses
GROUP BY CLASS
HAVING count(student) >= 5
