-- Query 1: Simple filtering
SELECT *
FROM learners
WHERE department = 'Computer Science';


-- Query 2: Year filtering
SELECT *
FROM learners
WHERE year_level = 3;


-- Query 3: Course filtering
SELECT *
FROM courses
WHERE credits = 4;


-- Query 4: Single JOIN
SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;


-- Query 5: Two JOINs
SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;


-- Query 6: Three JOINs
SELECT
    l.learner_name,
    c.course_name,
    i.instructor_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id;


-- Query 7: GROUP BY
SELECT
    department,
    COUNT(*) AS learner_count
FROM learners
GROUP BY department;


-- Query 8: Average grade
SELECT
    course_id,
    AVG(grade) AS average_grade
FROM enrollments
GROUP BY course_id;


-- Query 9: Assessment aggregation
SELECT
    assessment_type,
    AVG(score) AS average_score
FROM assessments
GROUP BY assessment_type;


-- Query 10: ORDER BY
SELECT *
FROM learners
ORDER BY learner_name;


-- Query 11: High grades
SELECT *
FROM enrollments
WHERE grade > 90
ORDER BY grade DESC;


-- Query 12: Multiple conditions
SELECT *
FROM learners
WHERE department = 'Computer Science'
AND year_level >= 3;


-- Query 13: Assessment JOIN
SELECT
    l.learner_name,
    a.assessment_type,
    a.score
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN assessments a
    ON e.enrollment_id = a.enrollment_id;


-- Query 14: Course performance
SELECT
    c.course_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS enrollment_count
FROM courses c
JOIN enrollments e
    ON c.course_id = e.course_id
GROUP BY c.course_name;


-- Query 15: Instructor performance
SELECT
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM instructors i
JOIN enrollments e
    ON i.instructor_id = e.instructor_id
GROUP BY i.instructor_name;