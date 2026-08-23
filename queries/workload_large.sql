SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT *
FROM enrollments
WHERE grade > 80;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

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

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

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

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT *
FROM enrollments
WHERE grade > 90;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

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

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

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

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT *
FROM learners
WHERE department = 'Mechanical'
AND year_level = 3;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT *
FROM learners
WHERE department = 'Information Technology'
AND year_level = 4;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT *
FROM learners
WHERE department = 'Electronics'
AND year_level = 4;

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

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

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

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT *
FROM learners
WHERE department = 'Computer Science'
AND year_level = 1;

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

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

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

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT *
FROM learners
WHERE department = 'Civil'
AND year_level = 3;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT *
FROM learners
WHERE department = 'Electronics'
AND year_level = 2;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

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

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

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

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT *
FROM courses
WHERE credits = 3;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT *
FROM courses
WHERE credits = 2;

SELECT *
FROM learners
WHERE department = 'Information Technology'
AND year_level = 2;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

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

SELECT *
FROM learners
WHERE department = 'Mechanical'
AND year_level = 1;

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

SELECT *
FROM learners
WHERE department = 'Computer Science'
AND year_level = 2;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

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

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT *
FROM learners
WHERE department = 'Civil'
AND year_level = 1;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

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

SELECT *
FROM learners
WHERE department = 'Computer Science'
AND year_level = 4;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT *
FROM learners
WHERE department = 'Information Technology'
AND year_level = 3;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT *
FROM enrollments
WHERE grade > 50;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT *
FROM learners
WHERE department = 'Mechanical'
AND year_level = 4;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT *
FROM courses
WHERE credits = 5;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT *
FROM courses
WHERE credits = 4;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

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

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT *
FROM learners
WHERE department = 'Information Technology'
AND year_level = 1;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT *
FROM learners
WHERE department = 'Mechanical'
AND year_level = 2;

SELECT *
FROM enrollments
WHERE grade > 60;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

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

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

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

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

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

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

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

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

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

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT *
FROM learners
WHERE department = 'Electronics'
AND year_level = 3;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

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

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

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

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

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

SELECT *
FROM learners
WHERE department = 'Computer Science'
AND year_level = 3;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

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

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT *
FROM learners
WHERE department = 'Electronics'
AND year_level = 1;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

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

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT *
FROM learners
WHERE department = 'Civil'
AND year_level = 4;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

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

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT *
FROM learners
WHERE department = 'Civil'
AND year_level = 2;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT *
FROM enrollments
WHERE grade > 70;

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

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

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

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.department,
    c.course_name,
    i.instructor_name,
    AVG(e.grade) AS average_grade,
    COUNT(e.enrollment_id) AS total_enrollments
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id
JOIN instructors i
    ON e.instructor_id = i.instructor_id
GROUP BY
    l.department,
    c.course_name,
    i.instructor_name
ORDER BY average_grade DESC;

SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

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

SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;

