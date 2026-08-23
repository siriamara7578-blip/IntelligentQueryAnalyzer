import psycopg2

try:
    connection = psycopg2.connect(
        host="localhost",
        database="query_performance_db",
        user="postgres",
        password="#A~s0510",
        port="5432"
    )

    print("Database connection successful!")

    connection.close()

except Exception as error:
    print("Database connection failed!")
    print(error)