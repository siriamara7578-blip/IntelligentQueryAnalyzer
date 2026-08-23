import psycopg2
import sqlparse
import re
import csv

# PostgreSQL connection
connection = psycopg2.connect(
    host="localhost",
    database="query_performance_db",
    user="postgres",
    password="#A~s0510",
    port="5432"
)

cursor = connection.cursor()

# Read SQL workload
with open("queries/workload_large.sql", "r") as file:
    sql_text = file.read()

# Split queries
queries = sqlparse.split(sql_text)

results = []

for query_id, query in enumerate(queries, start=1):

    query = query.strip()

    if not query:
        continue

    # Run EXPLAIN ANALYZE
    explain_query = "EXPLAIN (ANALYZE, FORMAT TEXT) " + query

    try:
        cursor.execute(explain_query)

        plan = "\n".join(
            row[0] for row in cursor.fetchall()
        )

        # Extract execution time
        match = re.search(
            r"Execution Time:\s*([\d.]+)\s*ms",
            plan
        )

        execution_time = (
            float(match.group(1))
            if match
            else None
        )

        # Extract planning time
        match = re.search(
            r"Planning Time:\s*([\d.]+)\s*ms",
            plan
        )

        planning_time = (
            float(match.group(1))
            if match
            else None
        )

        results.append([
            query_id,
            query,
            planning_time,
            execution_time
        ])

        print(
            f"Query {query_id} completed | "
            f"Execution Time: {execution_time} ms"
        )

    except Exception as error:

        print(
            f"Query {query_id} failed: {error}"
        )

        connection.rollback()

cursor.close()
connection.close()

# Save results
with open(
    "data/query_performance_dataset.csv",
    "w",
    newline="",
    encoding="utf-8"
) as file:

    writer = csv.writer(file)

    writer.writerow([
        "query_id",
        "query",
        "planning_time_ms",
        "execution_time_ms"
    ])

    writer.writerows(results)

print()
print("Query performance dataset created successfully!")
print("Saved to: data/query_performance_dataset.csv")