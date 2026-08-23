import random

queries = []

departments = [
    "Computer Science",
    "Information Technology",
    "Electronics",
    "Mechanical",
    "Civil"
]

# 1. Learner filtering queries
for department in departments:
    for year in range(1, 5):
        queries.append(
            f"""
SELECT *
FROM learners
WHERE department = '{department}'
AND year_level = {year};
"""
        )


# 2. Course filtering queries
for credits in range(2, 6):
    queries.append(
        f"""
SELECT *
FROM courses
WHERE credits = {credits};
"""
    )


# 3. Enrollment filtering queries
for grade in [50, 60, 70, 80, 90]:
    queries.append(
        f"""
SELECT *
FROM enrollments
WHERE grade > {grade};
"""
    )


# 4. Single JOIN queries
for i in range(40):
    queries.append(
        """
SELECT
    l.learner_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id;
"""
    )


# 5. Two JOIN queries
for i in range(40):
    queries.append(
        """
SELECT
    l.learner_name,
    c.course_name,
    e.grade
FROM learners l
JOIN enrollments e
    ON l.learner_id = e.learner_id
JOIN courses c
    ON e.course_id = c.course_id;
"""
    )


# 6. Three JOIN queries
for i in range(40):
    queries.append(
        """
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
"""
    )


# 7. Aggregation queries
for i in range(40):
    queries.append(
        """
SELECT
    course_id,
    AVG(grade) AS average_grade,
    COUNT(*) AS total_students
FROM enrollments
GROUP BY course_id;
"""
    )


# 8. Assessment queries
for i in range(40):
    queries.append(
        """
SELECT
    assessment_type,
    AVG(score) AS average_score,
    MAX(score) AS maximum_score,
    MIN(score) AS minimum_score
FROM assessments
GROUP BY assessment_type;
"""
    )


# 9. Complex queries
for i in range(40):
    queries.append(
        """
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
"""
    )


# Shuffle queries
random.shuffle(queries)

# Keep maximum 300 queries
queries = queries[:300]

# Save workload
with open("queries/workload_large.sql", "w") as file:

    for query in queries:
        file.write(query.strip())
        file.write("\n\n")

print("Large SQL workload created successfully!")
print("Total queries:", len(queries))
print("Saved to: queries/workload_large.sql")