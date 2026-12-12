# Given table: Find the manager with at least 5 direct 
#  Employee
#+-------------+---------+
#| Column Name | Type    |
#+-------------+---------+
#| id          | int     |
#| name        | varchar |
#| department  | varchar |
#| managerId   | int     |
#+-------------+---------+
# employees can also be managers so we find the employee managers who oversees at least 5 employees
SELECT id
FROM Employee e
JOIN (SELECT managerId
  FROM Employee e
  WHERE managerID IS NOT NULL
  GROUP BY managerID
  HAVING COUNT(managerId) >= 5
  ) m
ON e.id = m.managerId # e.id not e.managerId because we need to match id on Emmployee e table with managerId on m table

# alternate solution a self join instead of subquery like above
SELECT e.name
FROM Employee e
JOIN Employee ee
ON e.id = ee.managerId  # matches each rows with id = 1 to managerId = 1
GROUP BY e.id # consolidates all like ids
HAVING COUNT(e.id) >= 5
