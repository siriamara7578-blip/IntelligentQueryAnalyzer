import psycopg2
import random
from datetime import date, timedelta

connection = psycopg2.connect(
    host="localhost",
    database="query_performance_db",
    user="postgres",
    password="#A~s0510",
    port="5432"
)

cursor = connection.cursor()

# Generate 100,000 enrollments
for i in range(100000):

    learner_id = random.randint(1, 10000)
    course_id = random.randint(1, 1000)
    instructor_id = random.randint(1, 500)

    enrollment_date = date(2025, 1, 1) + timedelta(
        days=random.randint(0, 500)
    )

    grade = round(random.uniform(40, 100), 2)

    cursor.execute(
        """
        INSERT INTO enrollments
        (learner_id, course_id, instructor_id, enrollment_date, grade)
        VALUES (%s, %s, %s, %s, %s)
        """,
        (
            learner_id,
            course_id,
            instructor_id,
            enrollment_date,
            grade
        )
    )

connection.commit()

print("100,000 enrollments created.")

# Generate 200,000 assessments
for i in range(200000):

    enrollment_id = random.randint(1, 100000)

    assessment_type = random.choice([
        "Assignment",
        "Quiz",
        "Midterm",
        "Final"
    ])

    score = round(random.uniform(30, 100), 2)

    assessment_date = date(2025, 1, 1) + timedelta(
        days=random.randint(0, 500)
    )

    cursor.execute(
        """
        INSERT INTO assessments
        (enrollment_id, assessment_type, score, assessment_date)
        VALUES (%s, %s, %s, %s)
        """,
        (
            enrollment_id,
            assessment_type,
            score,
            assessment_date
        )
    )

connection.commit()

cursor.close()
connection.close()

print("200,000 assessments created.")
print("Enrollment and assessment data generation completed!")