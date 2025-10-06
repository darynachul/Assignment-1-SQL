# CTE creates table which represents personal data and average GPA of students are over 18 years old
WITH students_personal_data AS (
SELECT s.id, s.name, s.surname, p.age, u.program,u.department, AVG(g.GPA) AS GPA
FROM Students s
LEFT JOIN personal_data p ON s.id = p.students_id # Joining of 5 tables using SELECT and LEFT JOIN (students id as a key)
LEFT JOIN address a ON s.id = a.id_students
LEFT JOIN university_data u ON s.id = u.student_id
LEFT JOIN grades g ON s.id = g.id_student
WHERE p.age > 18 # WHERE filters students who are over 18 years old
GROUP BY s.name, s.surname, u.program, u.department, p.age # GROUP BY groups rows for aggregate functions
HAVING AVG(g.GPA) > 91 # HAVING filters students whose GPA is higher than 91
)
# UNION combines results of 2 SELECT statements according to department Technical Science and removes dublicates
SELECT s.name, s.surname, p.age, u.program,u.department, AVG(g.GPA) AS GPA
FROM Students s
LEFT JOIN personal_data p ON s.id = p.students_id
LEFT JOIN address a ON s.id = a.id_students
LEFT JOIN university_data u ON s.id = u.student_id
LEFT JOIN grades g ON s.id = g.id_student
WHERE p.age > 18 
GROUP BY s.name, s.surname, u.program, u.department, p.age
HAVING AVG(g.GPA) > (SELECT AVG(g.GPA) FROM grades g) #This SUBQUERY at first gets average GPA and then compare it with the GPA of each student
UNION 
SELECT s.name, s.surname, p.age, u.program,u.department, AVG(g.GPA) AS GPA
FROM Students s
LEFT JOIN personal_data p ON s.id = p.students_id
LEFT JOIN address a ON s.id = a.id_students
LEFT JOIN university_data u ON s.id = u.student_id
LEFT JOIN grades g ON s.id = g.id_student
WHERE u.department = 'Technical Science'
GROUP BY s.name, s.surname, u.program, u.department, p.age
ORDER BY GPA DESC #ORDER BY sorts rows based on GPA value from highest to lowest
LIMIT 3; #LIMIT displays only the first three rows from the table

