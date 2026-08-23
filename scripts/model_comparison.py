import pandas as pd
import numpy as np
import re

from sklearn.model_selection import train_test_split
from sklearn.metrics import (
    mean_absolute_error,
    mean_squared_error,
    r2_score
)

from sklearn.linear_model import LinearRegression
from sklearn.ensemble import RandomForestRegressor

from xgboost import XGBRegressor


# =========================================================
# LOAD DATASET
# =========================================================

DATA_FILE = "data/query_performance_dataset.csv"

df = pd.read_csv(DATA_FILE)

print()
print("===================================")
print("QUERY PERFORMANCE MODEL COMPARISON")
print("===================================")
print()

print("Dataset loaded successfully.")

print(
    "Number of queries:",
    len(df)
)


# =========================================================
# FEATURE EXTRACTION FUNCTION
# =========================================================

def extract_features(query, planning_time):

    query = str(query)

    query_upper = query.upper()


    # Length of SQL query

    query_length = len(query)


    # Number of JOIN operations

    number_of_joins = len(
        re.findall(
            r"\bJOIN\b",
            query_upper
        )
    )


    # Number of WHERE clauses

    number_of_where = len(
        re.findall(
            r"\bWHERE\b",
            query_upper
        )
    )


    # Number of GROUP BY operations

    number_of_group_by = len(
        re.findall(
            r"\bGROUP\s+BY\b",
            query_upper
        )
    )


    # Number of ORDER BY operations

    number_of_order_by = len(
        re.findall(
            r"\bORDER\s+BY\b",
            query_upper
        )
    )


    # Number of aggregate functions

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


    # Number of tables

    from_tables = re.findall(
        r"\bFROM\s+([A-Z0-9_]+)",
        query_upper
    )

    join_tables = re.findall(
        r"\bJOIN\s+([A-Z0-9_]+)",
        query_upper
    )


    tables = set(
        from_tables + join_tables
    )


    number_of_tables = len(
        tables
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

    features = extract_features(

        row["query"],

        row["planning_time_ms"]

    )

    feature_rows.append(features)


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


# =========================================================
# TARGET
# =========================================================

y = df[
    "execution_time_ms"
]


print()
print("Features extracted successfully.")

print()
print("Features used:")

for feature in feature_columns:

    print(
        "-",
        feature
    )


# =========================================================
# TRAIN TEST SPLIT
# =========================================================

X_train, X_test, y_train, y_test = train_test_split(

    X,

    y,

    test_size=0.2,

    random_state=42

)


print()
print(
    "Training queries:",
    len(X_train)
)

print(
    "Testing queries:",
    len(X_test)
)


# =========================================================
# MODELS
# =========================================================

models = {

    "Linear Regression":
        LinearRegression(),

    "Random Forest":
        RandomForestRegressor(

            n_estimators=100,

            random_state=42

        ),

    "XGBoost":
        XGBRegressor(

            n_estimators=100,

            max_depth=5,

            learning_rate=0.05,

            random_state=42,

            objective="reg:squarederror"

        )

}


# =========================================================
# TRAIN MODELS
# =========================================================

results = []


for name, model in models.items():

    print()
    print(
        "Training:",
        name
    )


    # Train

    model.fit(

        X_train,

        y_train

    )


    # Predict

    predictions = model.predict(

        X_test

    )


    # MAE

    mae = mean_absolute_error(

        y_test,

        predictions

    )


    # RMSE

    rmse = np.sqrt(

        mean_squared_error(

            y_test,

            predictions

        )

    )


    # R2

    r2 = r2_score(

        y_test,

        predictions

    )


    results.append({

        "Model": name,

        "MAE": round(

            mae,

            4

        ),

        "RMSE": round(

            rmse,

            4

        ),

        "R2": round(

            r2,

            4

        )

    })


# =========================================================
# MODEL COMPARISON
# =========================================================

results_df = pd.DataFrame(

    results

)


print()
print()
print("===================================")
print("MODEL COMPARISON RESULTS")
print("===================================")
print()

print(

    results_df.to_string(

        index=False

    )

)


# =========================================================
# BEST MODEL
# =========================================================

best_model = results_df.loc[

    results_df["MAE"].idxmin()

]


print()
print("===================================")
print("BEST MODEL")
print("===================================")
print()


print(

    "Model:",

    best_model["Model"]

)


print(

    "MAE:",

    best_model["MAE"]

)


print(

    "RMSE:",

    best_model["RMSE"]

)


print(

    "R2:",

    best_model["R2"]

)


# =========================================================
# SAVE RESULTS
# =========================================================

OUTPUT_FILE = (

    "data/model_comparison_results.csv"

)


results_df.to_csv(

    OUTPUT_FILE,

    index=False

)


print()
print(
    "Results saved successfully:"
)

print(
    OUTPUT_FILE
)

print()
print("===================================")
print("STEP 44 COMPLETED")
print("===================================")