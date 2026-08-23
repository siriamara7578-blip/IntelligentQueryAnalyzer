import re


def analyze_query(query):

    recommendations = []

    query_upper = query.upper()


    # JOIN recommendation
    if "JOIN" in query_upper:

        recommendations.append(
            "JOIN detected: consider indexes on the columns used in JOIN conditions."
        )


    # WHERE recommendation
    if "WHERE" in query_upper:

        recommendations.append(
            "WHERE condition detected: consider indexing frequently filtered columns."
        )


    # ORDER BY recommendation
    if "ORDER BY" in query_upper:

        recommendations.append(
            "ORDER BY detected: consider an index on the sorting column."
        )


    # GROUP BY recommendation
    if "GROUP BY" in query_upper:

        recommendations.append(
            "GROUP BY detected: consider indexing frequently grouped columns."
        )


    # Aggregation recommendation
    aggregation_functions = [
        "COUNT(",
        "SUM(",
        "AVG(",
        "MAX(",
        "MIN("
    ]

    if any(
        function in query_upper
        for function in aggregation_functions
    ):

        recommendations.append(
            "Aggregation detected: verify execution plan and consider suitable indexes."
        )


    # SELECT * recommendation
    if re.search(
        r"SELECT\s+\*",
        query_upper
    ):

        recommendations.append(
            "SELECT * detected: select only the columns required by the application."
        )


    # No recommendation
    if not recommendations:

        recommendations.append(
            "No basic optimization issue detected. Check the PostgreSQL execution plan for deeper optimization."
        )


    return recommendations
if __name__ == "__main__":

    test_query = """
    SELECT *
    FROM learners l
    JOIN enrollments e
        ON l.learner_id = e.learner_id
    WHERE e.grade > 80
    ORDER BY e.grade DESC;
    """

    recommendations = analyze_query(
        test_query
    )

    for recommendation in recommendations:

        print("-", recommendation)