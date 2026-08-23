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

# Generate learners
for i in range(10000):
    cursor.execute(
        """
        INSERT INTO learners
        (learner_name, email_address, department, year_level)
        VALUES (%s, %s, %s, %s)
        """,
        (
            f"Learner_{i}",
            f"learner{i}@example.com",
            random.choice([
                "Computer Science",
                "Information Technology",
                "Electronics",
                "Mechanical",
                "Civil"
            ]),
            random.randint(1, 4)
        )
    )

# Generate courses
for i in range(1000):
    cursor.execute(
        """
        INSERT INTO courses
        (course_name, department, credits)
        VALUES (%s, %s, %s)
        """,
        (
            f"Course_{i}",
            random.choice([
                "Computer Science",
                "Information Technology",
                "Electronics",
                "Mechanical",
                "Civil"
            ]),
            random.randint(2, 5)
        )
    )

# Generate instructors
for i in range(500):
    cursor.execute(
        """
        INSERT INTO instructors
        (instructor_name, department, experience_years)
        VALUES (%s, %s, %s)
        """,
        (
            f"Instructor_{i}",
            random.choice([
                "Computer Science",
                "Information Technology",
                "Electronics",
                "Mechanical",
                "Civil"
            ]),
            random.randint(1, 25)
        )
    )

connection.commit()

cursor.close()
connection.close()

print("Large dataset created successfully!")