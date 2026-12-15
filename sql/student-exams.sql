select s.student_id, s.student_name, su.subject_name, count(e.student_id) as attended_exams
FROM Students s
CROSS JOIN Subjects su
LEFT JOIN Examinations e
ON s.student_id = e.student_id
AND su.subject_name = e.subject_name
GROUP by s.student_id, s.student_name, su.subject_name # should be id, name and subject so it show the different subjects under each student instead of lumping them in one category
  #for example sttudent 1 has one row each for english and math but if only group by student_id one row will contain both math and english
ORDER by s.student_id, s.student_name, su.subject_name
