# easy difficulty
# retrive all classes with at least five students
# table has rows named student and class example student A, MATH... B, SCIENCE...

SELECT class
FROM Courses
GROUP BY CLASS
HAVING count(student) >= 5

# HAVING is an aggregate function unlike WHERE, should be after GROUP BY
