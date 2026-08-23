import pandas as pd
import matplotlib.pyplot as plt
import os
import re

from xgboost import XGBRegressor


# =========================================================
# PATHS
# =========================================================

DATA_FILE = "data/query_performance_dataset.csv"

OUTPUT_FOLDER = "results"

os.makedirs(
    OUTPUT_FOLDER,
    exist_ok=True
)


# =========================================================
# LOAD DATA
# =========================================================

df = pd.read_csv(
    DATA_FILE
)


# =========================================================
# FEATURE EXTRACTION
# =========================================================

def extract_features(query, planning_time):

    query = str(query)

    query_upper = query.upper()

    query_length = len(query)

    number_of_joins = len(
        re.findall(
            r"\bJOIN\b",
            query_upper
        )
    )

    number_of_where = len(
        re.findall(
            r"\bWHERE\b",
            query_upper
        )
    )

    number_of_group_by = len(
        re.findall(
            r"\bGROUP\s+BY\b",
            query_upper
        )
    )

    number_of_order_by = len(
        re.findall(
            r"\bORDER\s+BY\b",
            query_upper
        )
    )

    number_of_aggregations = (

        len(re.findall(
            r"\bCOUNT\s*\(",
            query_upper
        ))

        +

        len(re.findall(
            r"\bAVG\s*\(",
            query_upper
        ))

        +

        len(re.findall(
            r"\bSUM\s*\(",
            query_upper
        ))

        +

        len(re.findall(
            r"\bMIN\s*\(",
            query_upper
        ))

        +

        len(re.findall(
            r"\bMAX\s*\(",
            query_upper
        ))

    )

    from_tables = re.findall(
        r"\bFROM\s+([A-Z0-9_]+)",
        query_upper
    )

    join_tables = re.findall(
        r"\bJOIN\s+([A-Z0-9_]+)",
        query_upper
    )

    number_of_tables = len(
        set(
            from_tables + join_tables
        )
    )

    return [

        query_length,

        number_of_joins,

        number_of_where,

        number_of_group_by,

        number_of_order_by,

        number_of_aggregations,

        number_of_tables,

        float(planning_time)

    ]


# =========================================================
# CREATE FEATURES
# =========================================================

feature_rows = []


for _, row in df.iterrows():

    feature_rows.append(

        extract_features(

            row["query"],

            row["planning_time_ms"]

        )

    )


feature_names = [

    "Query Length",

    "Number of Joins",

    "Number of WHERE",

    "Number of GROUP BY",

    "Number of ORDER BY",

    "Number of Aggregations",

    "Number of Tables",

    "Planning Time"

]


X = pd.DataFrame(

    feature_rows,

    columns=feature_names

)


y = df[
    "execution_time_ms"
]


# =========================================================
# TRAIN XGBOOST
# =========================================================

model = XGBRegressor(

    n_estimators=100,

    max_depth=5,

    learning_rate=0.05,

    random_state=42,

    objective="reg:squarederror"

)


model.fit(

    X,

    y

)


# =========================================================
# FEATURE IMPORTANCE
# =========================================================

importance = model.feature_importances_


importance_df = pd.DataFrame({

    "Feature":
        feature_names,

    "Importance":
        importance

})


importance_df = importance_df.sort_values(

    by="Importance",

    ascending=False

)


# =========================================================
# PRINT RESULTS
# =========================================================

print()

print(
    "==================================="
)

print(
    "FEATURE IMPORTANCE"
)

print(
    "==================================="
)

print()

print(

    importance_df.to_string(
        index=False
    )

)


# =========================================================
# CREATE GRAPH
# =========================================================

plt.figure(

    figsize=(10, 6)

)


plt.barh(

    importance_df["Feature"],

    importance_df["Importance"]

)


plt.xlabel(

    "Importance Score"

)


plt.ylabel(

    "SQL Query Feature"

)


plt.title(

    "XGBoost Feature Importance for Query Performance"

)


plt.gca().invert_yaxis()


plt.tight_layout()


plt.savefig(

    "results/feature_importance.png",

    dpi=300

)


plt.close()


# =========================================================
# SAVE DATA
# =========================================================

importance_df.to_csv(

    "results/feature_importance.csv",

    index=False

)


# =========================================================
# COMPLETE
# =========================================================

print()

print(
    "Graph created:"
)

print(
    "results/feature_importance.png"
)

print()

print(
    "Data saved:"
)

print(
    "results/feature_importance.csv"
)

print()

print(
    "STEP 47 COMPLETED"
)
