import pandas as pd
import os


# =========================================================
# FILE PATHS
# =========================================================

MODEL_RESULTS = "data/model_comparison_results.csv"

FEATURE_RESULTS = "results/feature_importance.csv"

PREDICTION_RESULTS = "results/actual_vs_predicted.csv"

OUTPUT_FILE = "results/research_results_summary.txt"


# =========================================================
# CREATE RESULTS FOLDER
# =========================================================

os.makedirs(
    "results",
    exist_ok=True
)


# =========================================================
# LOAD MODEL RESULTS
# =========================================================

model_results = pd.read_csv(
    MODEL_RESULTS
)


# =========================================================
# FIND BEST MODEL
# =========================================================

best_model = model_results.loc[
    model_results["MAE"].idxmin()
]


# =========================================================
# LOAD FEATURE IMPORTANCE
# =========================================================

feature_results = pd.read_csv(
    FEATURE_RESULTS
)


# =========================================================
# LOAD PREDICTIONS
# =========================================================

prediction_results = pd.read_csv(
    PREDICTION_RESULTS
)


# =========================================================
# CALCULATE PREDICTION STATISTICS
# =========================================================

actual = prediction_results[
    "Actual_Time_ms"
]

predicted = prediction_results[
    "Predicted_Time_ms"
]


absolute_error = (
    abs(actual - predicted)
)


average_actual = (
    actual.mean()
)


average_predicted = (
    predicted.mean()
)


average_error = (
    absolute_error.mean()
)


# =========================================================
# CREATE SUMMARY
# =========================================================

summary = []


summary.append(
    "INTELLIGENT QUERY PERFORMANCE ANALYZER"
)

summary.append(
    "RESEARCH RESULTS SUMMARY"
)

summary.append(
    "=" * 60
)

summary.append("")


# =========================================================
# DATASET
# =========================================================

summary.append(
    "DATASET"
)

summary.append(
    "-" * 60
)

summary.append(

    "Total Queries: "
    + str(
        len(prediction_results)
    )

)

summary.append("")


# =========================================================
# MODEL COMPARISON
# =========================================================

summary.append(
    "MODEL COMPARISON"
)

summary.append(
    "-" * 60
)

summary.append(

    model_results.to_string(
        index=False
    )

)

summary.append("")


# =========================================================
# BEST MODEL
# =========================================================

summary.append(
    "BEST PERFORMING MODEL"
)

summary.append(
    "-" * 60
)

summary.append(

    "Model: "
    + str(
        best_model["Model"]
    )

)

summary.append(

    "MAE: "
    + str(
        best_model["MAE"]
    )
    + " ms"

)

summary.append(

    "RMSE: "
    + str(
        best_model["RMSE"]
    )
    + " ms"

)

summary.append(

    "R2 Score: "
    + str(
        best_model["R2"]
    )

)

summary.append("")


# =========================================================
# PREDICTION ANALYSIS
# =========================================================

summary.append(
    "PREDICTION ANALYSIS"
)

summary.append(
    "-" * 60
)

summary.append(

    "Average Actual Execution Time: "
    + str(
        round(
            average_actual,
            4
        )
    )
    + " ms"

)

summary.append(

    "Average Predicted Execution Time: "
    + str(
        round(
            average_predicted,
            4
        )
    )
    + " ms"

)

summary.append(

    "Average Absolute Prediction Error: "
    + str(
        round(
            average_error,
            4
        )
    )
    + " ms"

)

summary.append("")


# =========================================================
# FEATURE IMPORTANCE
# =========================================================

summary.append(
    "FEATURE IMPORTANCE"
)

summary.append(
    "-" * 60
)


for _, row in feature_results.iterrows():

    summary.append(

        str(
            row["Feature"]
        )

        + ": "

        + str(
            round(
                row["Importance"],
                6
            )
        )

    )


summary.append("")


# =========================================================
# RESEARCH INTERPRETATION
# =========================================================

summary.append(
    "RESEARCH INTERPRETATION"
)

summary.append(
    "-" * 60
)

summary.append(

    "The experimental results compare "
    "Linear Regression, Random Forest, "
    "and XGBoost for SQL execution-time "
    "prediction."

)

summary.append("")

summary.append(

    "The model with the lowest MAE "
    "is considered the best-performing "
    "model for execution-time prediction."

)

summary.append("")

summary.append(

    "Feature importance analysis identifies "
    "the SQL query characteristics that "
    "contribute most strongly to predicted "
    "query execution time."

)

summary.append("")


# =========================================================
# SAVE FILE
# =========================================================

with open(

    OUTPUT_FILE,

    "w",

    encoding="utf-8"

) as file:

    file.write(

        "\n".join(
            summary
        )

    )


# =========================================================
# DISPLAY
# =========================================================

print()

print(
    "=========================================="
)

print(
    "RESEARCH RESULTS SUMMARY CREATED"
)

print(
    "=========================================="
)

print()

print(
    "Output file:"
)

print(
    OUTPUT_FILE
)

print()

print(
    "Best Model:",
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

print()

print(
    "STEP 48 COMPLETED"
)