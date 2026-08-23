import pandas as pd
import matplotlib.pyplot as plt
import os
import re

from sklearn.model_selection import train_test_split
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

def extract_features(
    query,
    planning_time
):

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

        len(
            re.findall(
                r"\bCOUNT\s*\(",
                query_upper
            )
        )

        +

        len(
            re.findall(
                r"\bAVG\s*\(",
                query_upper
            )
        )

        +

        len(
            re.findall(
                r"\bSUM\s*\(",
                query_upper
            )
        )

        +

        len(
            re.findall(
                r"\bMIN\s*\(",
                query_upper
            )
        )

        +

        len(
            re.findall(
                r"\bMAX\s*\(",
                query_upper
            )
        )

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


feature_columns = [

    "query_length",

    "number_of_joins",

    "number_of_where",

    "number_of_group_by",

    "number_of_order_by",

    "number_of_aggregations",

    "number_of_tables",

    "planning_time_ms"

]


X = pd.DataFrame(

    feature_rows,

    columns=feature_columns

)


y = df[
    "execution_time_ms"
]


# =========================================================
# TRAIN TEST SPLIT
# =========================================================

X_train, X_test, y_train, y_test = train_test_split(

    X,

    y,

    test_size=0.2,

    random_state=42

)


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

    X_train,

    y_train

)


# =========================================================
# PREDICTION
# =========================================================

predictions = model.predict(

    X_test

)


# =========================================================
# ACTUAL VS PREDICTED GRAPH
# =========================================================

plt.figure(

    figsize=(8, 6)

)


plt.scatter(

    y_test,

    predictions

)


# Perfect prediction line

minimum = min(

    y_test.min(),

    predictions.min()

)


maximum = max(

    y_test.max(),

    predictions.max()

)


plt.plot(

    [minimum, maximum],

    [minimum, maximum],

    linestyle="--"

)


plt.xlabel(

    "Actual Execution Time (ms)"

)


plt.ylabel(

    "Predicted Execution Time (ms)"

)


plt.title(

    "Actual vs Predicted Query Execution Time"

)


plt.tight_layout()


plt.savefig(

    "results/actual_vs_predicted.png",

    dpi=300

)


plt.close()


# =========================================================
# SAVE PREDICTIONS
# =========================================================

prediction_df = pd.DataFrame({

    "Actual_Time_ms":
        y_test.values,

    "Predicted_Time_ms":
        predictions

})


prediction_df.to_csv(

    "results/actual_vs_predicted.csv",

    index=False

)


# =========================================================
# COMPLETE
# =========================================================

print()

print(
    "==================================="
)

print(
    "ACTUAL VS PREDICTED GRAPH CREATED"
)

print(
    "==================================="
)

print()

print(
    "Graph:"
)

print(
    "results/actual_vs_predicted.png"
)

print()

print(
    "Data:"
)

print(
    "results/actual_vs_predicted.csv"
)

print()

print(
    "STEP 46 COMPLETED"
)
