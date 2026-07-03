CREATE DATABASE tutoring_analytics;
USE tutoring_analytics;
CREATE TABLE tutoring_data (
    lesson_date text,
    student_id INT,
    tutor_id INT,
    mode VARCHAR(20),
    duration_minutes INT,
    lesson_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    age_group VARCHAR(20),
    cefr_level VARCHAR(10),
    learning_goal VARCHAR(50),
    assigned_tutor_id INT,
    prep_profile VARCHAR(20),
    tutor_name VARCHAR(100),
    experience_level VARCHAR(20),
    hourly_rate DECIMAL(10,2),
    status VARCHAR(20),
    prep_time_minutes INT,
    travel_time_minutes INT,
    platform VARCHAR(50),
    base_price DECIMAL(10,2),
    final_price DECIMAL(10,2)
);
-- select all records
select * from tutoring_data;
-- count all records
SELECT COUNT(*) FROM tutoring_data;
-- describe the record
DESCRIBE tutoring_data;
-- get first 10 record
SELECT * FROM tutoring_data LIMIT 10;
-- data cleaning check any missing values
SELECT * 
FROM tutoring_data
WHERE student_id IS NULL;
-- check any duplicate values in lesson_id
SELECT lesson_id, COUNT(*)
FROM tutoring_data
GROUP BY lesson_id
HAVING COUNT(*) > 1;
-- Total Students
SELECT COUNT(DISTINCT student_id) AS total_students
FROM tutoring_data;
-- Total Tutors
SELECT COUNT(DISTINCT tutor_id) AS total_tutors
FROM tutoring_data;
-- Total Revenue
SELECT SUM(final_price) AS total_revenue
FROM tutoring_data;
-- Average Lesson Duration
SELECT AVG(duration_minutes)
FROM tutoring_data;
-- Students group by age
SELECT age_group,
       COUNT(*) AS total_students
FROM tutoring_data
GROUP BY age_group;
-- Students by CEFR Level
SELECT cefr_level,
       COUNT(*) AS total_students
FROM tutoring_data
GROUP BY cefr_level;
-- Learning Goal Analysis
SELECT learning_goal,
       COUNT(*) AS total_students
FROM tutoring_data
GROUP BY learning_goal
ORDER BY total_students DESC;
-- Lesson Mode Analysis 
SELECT mode,
       COUNT(*) AS total_lessons
FROM tutoring_data
GROUP BY mode;
-- Lesson Status Analysis
SELECT status,
       COUNT(*) AS total_lessons
FROM tutoring_data
GROUP BY status;
-- Average Lesson Duration
SELECT AVG(duration_minutes) AS avg_duration
FROM tutoring_data;
-- case function 
select duration_minutes,
case
when duration_minutes < 60 then "low duration time period" 
when duration_minutes >60 then "high duration time period"
when duration_minutes = 60 then "medium duration time period"
end as duration_cato from tutoring_data;
-- aggregate function
select min(base_price),min(final_price) from tutoring_data;
select max(base_price),max(final_price) from tutoring_data;
select count(*) as cnt from tutoring_data;
select avg(base_price),avg(final_price) from tutoring_data;
select sum(base_price),sum(final_price) from tutoring_data;
-- where clause
select student_id,duration_minutes from tutoring_data where duration_minutes = 45 ;
select student_id,status from tutoring_data where status = "completed";
select student_id,mode from tutoring_data where mode = "online";
select student_id,age_group from tutoring_data where age_group ="pre_teen";
-- having clause
SELECT tutor_name,
       COUNT(*) AS total_lessons
FROM tutoring_data
GROUP BY tutor_name
HAVING COUNT(*) > 100;
SELECT tutor_name,
       SUM(final_price) AS revenue
FROM tutoring_data
GROUP BY tutor_name
HAVING SUM(final_price) > 50000;
SELECT cefr_level,
       COUNT(*) AS total_lessons
FROM tutoring_data
GROUP BY cefr_level
HAVING COUNT(*) > 500;
-- order by clause
select student_id from tutoring_data order by student_id desc;
select student_id,base_price from tutoring_data order by base_price asc;
SELECT tutor_name,
       final_price
FROM tutoring_data
ORDER BY final_price;
SELECT tutor_name,
       experience_level,
       final_price
FROM tutoring_data
ORDER BY experience_level,
         final_price DESC;
-- limit,offset
select * from tutoring_data limit 10;
select *from tutoring_data order by duration_minutes asc limit 10;
SELECT *
FROM tutoring_data
LIMIT 5,10;
-- view
CREATE VIEW tutor_revenue AS
SELECT tutor_name,
       SUM(final_price) AS revenue
FROM tutoring_data
GROUP BY tutor_name;
-- ctas
CREATE TABLE tutor_revenue_table AS
SELECT tutor_name,
       SUM(final_price) revenue
FROM tutoring_data
GROUP BY tutor_name;
-- joins
CREATE TABLE Students AS
SELECT DISTINCT
    student_id,
    student_name,
    age_group,
    cefr_level,
    learning_goal,
    prep_profile
FROM tutoring_data;
CREATE TABLE Tutors AS
SELECT DISTINCT
    tutor_id,
    tutor_name,
    experience_level,
    hourly_rate
FROM tutoring_data;
CREATE TABLE Lessons AS
SELECT
    lesson_id,
    lesson_date,
    student_id,
    tutor_id,
    assigned_tutor_id,
    mode,
    duration_minutes,
    status,
    prep_time_minutes,
    travel_time_minutes,
    platform,
    base_price,
    final_price
FROM tutoring_data;
-- inner joins
SELECT
    l.lesson_id,
    s.student_name,
    t.tutor_name,
    l.lesson_date
FROM Lessons l
INNER JOIN Students s
    ON l.student_id = s.student_id
INNER JOIN Tutors t
    ON l.tutor_id = t.tutor_id;
-- left joins
SELECT
    s.student_name,
    l.lesson_id,
    l.lesson_date
FROM Students s
LEFT JOIN Lessons l
    ON s.student_id = l.student_id;
-- right joins
SELECT
    s.student_name,
    l.lesson_id
FROM Students s
RIGHT JOIN Lessons l
    ON s.student_id = l.student_id;
-- set operation
-- union
SELECT student_name
FROM tutoring_data
WHERE cefr_level = 'A1'

UNION

SELECT student_name
FROM tutoring_data
WHERE cefr_level = 'A2';
-- union all
SELECT tutor_id
FROM tutoring_data
WHERE mode = 'Online'

UNION ALL

SELECT tutor_id
FROM tutoring_data
WHERE mode = 'Offline';
-- intersect
SELECT student_id
FROM tutoring_data
WHERE mode = 'Online'
INTERSECT
SELECT student_id
FROM tutoring_data
WHERE mode = 'Offline';
-- expect
SELECT student_id
FROM tutoring_data
WHERE mode = 'Online'
EXCEPT
SELECT student_id
FROM tutoring_data
WHERE mode = 'Offline';
-- analytical finction 
-- row number
SELECT
    tutor_name,
    lesson_id,
    lesson_date,
    ROW_NUMBER() OVER (
        PARTITION BY tutor_name
        ORDER BY lesson_date
    ) AS lesson_number
FROM tutoring_data;
-- rank
SELECT
    tutor_name,
    hourly_rate,
    RANK() OVER (
        ORDER BY hourly_rate DESC
    ) AS rank_no
FROM tutoring_data;
-- dense rank
SELECT
    tutor_name,
    hourly_rate,
    DENSE_RANK() OVER (
        ORDER BY hourly_rate DESC
    ) AS rank_no
FROM tutoring_data;
-- lag
SELECT
    lesson_date,
    final_price,
    LAG(final_price) OVER (
        ORDER BY lesson_date
    ) AS previous_price
FROM tutoring_data;
-- lead
SELECT
    lesson_date,
    final_price,
    LEAD(final_price) OVER (
        ORDER BY lesson_date
    ) AS next_price
FROM tutoring_data;
-- Stored Procedure
DELIMITER //

CREATE PROCEDURE GetAllLessons()
BEGIN
    SELECT *
    FROM tutoring_data;
END //

DELIMITER ;
CALL GetAllLessons();