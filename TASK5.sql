USE intern_training_db;


#COUNT with GROUP BY (Department-wise Students)
SELECT DEPARTMENT, COUNT(*) AS STUDENT_COUNT
FROM STUDENTS4
GROUP BY DEPARTMENT;

#AVG – Average Marks by Department
select department,avg(marks) as average_marks
from students4 
group by department;

#MIN & MAX – Lowest and Highest Marks per Department
SELECT 
    MIN(marks) AS minimum_marks,
    MAX(marks) AS maximum_marks
FROM students4;

#Group Students by Age
SELECT age,count(*)AS TOTAL_STUDENTS
FROM STUDENTS4
group by age
order by age;

#SUM – Total Marks by Department
SELECT department, SUM(marks) AS total_marks
FROM students4
GROUP BY department;

#Using HAVING
SELECT department, COUNT(*) AS student_count
FROM students4
GROUP BY department
HAVING COUNT(*) > 2;

#WHERE + GROUP BY + HAVING Together
SELECT department, AVG(marks) AS avg_marks
FROM students4
WHERE marks IS NOT NULL
GROUP BY department
HAVING AVG(marks) > 60;

#Handling NULLs in Aggregates
SELECT
COUNT(marks) AS count_marks,
COUNT(*) AS total_rows
FROM students4;

SELECT AVG(marks) FROM students4;



SELECT * FROM STUDENTS4;