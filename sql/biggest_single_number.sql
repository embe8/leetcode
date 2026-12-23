# given a table named MyNumbers containing a row named num, return the max number if it exists else return null
# example: num 2, 3, 4, 5, (each element is a row under column num)
# Solution 1: with subquery
SELECT MAX(num) as num
FROM (select num
  from MyNums
  group by num
  having count(num) = 1
  ) as unique_numbers

