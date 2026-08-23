import pandas as pd
import re

# Load the query performance dataset
df = pd.read_csv("data/query_performance_dataset.csv")


def count_keyword(query, keyword):
    return len(
        re.findall(
            r"\b" + keyword + r"\b",
            query,
            re.IGNORECASE
        )
    )


def count_tables(query):
    tables = re.findall(
        r"\b(?:FROM|JOIN)\s+([a-zA-Z_][a-zA-Z0-9_]*)",
        query,
        re.IGNORECASE
    )

    return len(set(tables))


# Query length
df["query_length"] = df["query"].apply(len)


# Number of JOINs
df["number_of_joins"] = df["query"].apply(
    lambda x: count_keyword(x, "JOIN")
)


# Number of WHERE conditions
df["number_of_where"] = df["query"].apply(
    lambda x: count_keyword(x, "WHERE")
)


# Number of GROUP BY
df["number_of_group_by"] = df["query"].apply(
    lambda x: count_keyword(x, "GROUP")
)


# Number of ORDER BY
df["number_of_order_by"] = df["query"].apply(
    lambda x: count_keyword(x, "ORDER")
)


# Number of aggregate functions
df["number_of_aggregations"] = df["query"].apply(
    lambda x:
        count_keyword(x, "COUNT")
        + count_keyword(x, "AVG")
        + count_keyword(x, "SUM")
        + count_keyword(x, "MAX")
        + count_keyword(x, "MIN")
)


# Number of tables
df["number_of_tables"] = df["query"].apply(
    count_tables
)


# Save feature dataset
df.to_csv(
    "data/query_features.csv",
    index=False
)

print("Feature extraction completed!")
print()
print("Saved to:")
print("data/query_features.csv")

print()
print("Features:")
print(df.columns.tolist())