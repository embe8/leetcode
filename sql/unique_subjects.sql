# number of unique subjects (EASY) (SORTING and GROUPING)

SELECT teacher_id, COUNT(DISTINCT subject_id) as cnt
FROM Teacher
GROUP by teacher_id
