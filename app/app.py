import sys
import os
import re
import csv

# =========================================================
# PROJECT ROOT
# =========================================================

PROJECT_ROOT = os.path.dirname(
    os.path.dirname(
        os.path.abspath(__file__)
    )
)

sys.path.insert(0, PROJECT_ROOT)


# =========================================================
# IMPORTS
# =========================================================

from flask import Flask, render_template, request

import psycopg2
import joblib
import pandas as pd

from scripts.query_optimizer import analyze_query


# =========================================================
# FLASK APP
# =========================================================

app = Flask(__name__)


# =========================================================
# FILE PATHS
# =========================================================

HISTORY_FILE = os.path.join(
    PROJECT_ROOT,
    "app",
    "query_history.csv"
)

MODEL_PATH = os.path.join(
    PROJECT_ROOT,
    "models",
    "xgboost_model.pkl"
)

ANOMALY_MODEL_PATH = os.path.join(
    PROJECT_ROOT,
    "models",
    "isolation_forest_model.pkl"
)

MODEL_RESULTS_FILE = os.path.join(
    PROJECT_ROOT,
    "data",
    "model_comparison_results.csv"
)


# =========================================================
# LOAD XGBOOST MODEL
# =========================================================

try:

    model = joblib.load(
        MODEL_PATH
    )

    print("XGBoost model loaded successfully.")

except Exception as error:

    print(
        "XGBoost model loading error:",
        error
    )

    model = None


# =========================================================
# LOAD ANOMALY MODEL
# =========================================================

try:

    anomaly_model = joblib.load(
        ANOMALY_MODEL_PATH
    )

    print(
        "Anomaly model loaded successfully."
    )

except Exception as error:

    print(
        "Anomaly model loading error:",
        error
    )

    anomaly_model = None


# =========================================================
# DATABASE CONNECTION
# =========================================================

def get_database_connection():

    return psycopg2.connect(

        host="localhost",

        database="query_performance_db",

        user="postgres",

        password="#A~s0510",

        port="5432"

    )


# =========================================================
# QUERY HISTORY
# =========================================================

def save_query_history(
    query,
    actual_time,
    predicted_time,
    anomaly_status
):

    file_exists = os.path.exists(
        HISTORY_FILE
    )


    with open(
        HISTORY_FILE,
        "a",
        newline="",
        encoding="utf-8"
    ) as file:

        writer = csv.writer(file)


        if (
            not file_exists
            or os.path.getsize(HISTORY_FILE) == 0
        ):

            writer.writerow([

                "query",
                "actual_time_ms",
                "predicted_time_ms",
                "anomaly_status"

            ])


        writer.writerow([

            query,
            round(actual_time, 2),
            round(predicted_time, 2),
            anomaly_status

        ])


# =========================================================
# GET HISTORY
# =========================================================

def get_query_history():

    if not os.path.exists(
        HISTORY_FILE
    ):

        return []


    try:

        data = pd.read_csv(
            HISTORY_FILE
        )


        if data.empty:

            return []


        return data.to_dict(
            orient="records"
        )


    except Exception:

        return []


# =========================================================
# WORKLOAD STATISTICS
# =========================================================

def get_workload_statistics():

    history = get_query_history()


    if not history:

        return {

            "total_queries": 0,

            "average_time": 0,

            "fastest_query": 0,

            "slowest_query": 0,

            "anomalies": 0

        }


    data = pd.DataFrame(
        history
    )


    average_time = data[
        "actual_time_ms"
    ].mean()


    fastest_query = data[
        "actual_time_ms"
    ].min()


    slowest_query = data[
        "actual_time_ms"
    ].max()


    anomalies = (

        data[
            "anomaly_status"
        ]

        .astype(str)

        .str.contains(
            "ANOMALY",
            case=False,
            na=False
        )

        .sum()

    )


    return {

        "total_queries":
            len(data),

        "average_time":
            round(
                float(
                    average_time
                ),
                2
            ),

        "fastest_query":
            round(
                float(
                    fastest_query
                ),
                2
            ),

        "slowest_query":
            round(
                float(
                    slowest_query
                ),
                2
            ),

        "anomalies":
            int(
                anomalies
            )

    }


# =========================================================
# MODEL PERFORMANCE
# =========================================================

def get_model_performance():

    if not os.path.exists(
        MODEL_RESULTS_FILE
    ):

        return []


    try:

        data = pd.read_csv(
            MODEL_RESULTS_FILE
        )


        return data.to_dict(
            orient="records"
        )


    except Exception:

        return []


# =========================================================
# FEATURE EXTRACTION
# =========================================================

def extract_features(
    query,
    planning_time
):

    query = str(query)

    query_upper = query.upper()


    query_length = len(
        query
    )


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
            from_tables
            +
            join_tables
        )

    )


    return pd.DataFrame(

        [[

            query_length,

            number_of_joins,

            number_of_where,

            number_of_group_by,

            number_of_order_by,

            number_of_aggregations,

            number_of_tables,

            float(planning_time)

        ]],

        columns=[

            "query_length",

            "number_of_joins",

            "number_of_where",

            "number_of_group_by",

            "number_of_order_by",

            "number_of_aggregations",

            "number_of_tables",

            "planning_time_ms"

        ]

    )


# =========================================================
# EXECUTION PLAN ANALYSIS
# =========================================================

def analyze_execution_plan(plan):

    scan_types = []

    join_types = []


    if "Seq Scan" in plan:

        scan_types.append(
            "Sequential Scan"
        )


    if "Index Scan" in plan:

        scan_types.append(
            "Index Scan"
        )


    if "Index Only Scan" in plan:

        scan_types.append(
            "Index Only Scan"
        )


    if "Bitmap Heap Scan" in plan:

        scan_types.append(
            "Bitmap Heap Scan"
        )


    if "Hash Join" in plan:

        join_types.append(
            "Hash Join"
        )


    if "Nested Loop" in plan:

        join_types.append(
            "Nested Loop"
        )


    if "Merge Join" in plan:

        join_types.append(
            "Merge Join"
        )


    return {

        "scan_types":
            scan_types,

        "join_types":
            join_types

    }


# =========================================================
# HOME
# =========================================================

@app.route(
    "/",
    methods=[
        "GET",
        "POST"
    ]
)

def home():

    result = None


    history = get_query_history()


    statistics = (
        get_workload_statistics()
    )


    model_performance = (
        get_model_performance()
    )


    chart_labels = []

    actual_times = []

    predicted_times = []


    for index, row in enumerate(
        history
    ):

        chart_labels.append(
            "Query "
            +
            str(index + 1)
        )


        try:

            actual_times.append(

                float(
                    row[
                        "actual_time_ms"
                    ]
                )

            )


            predicted_times.append(

                float(
                    row[
                        "predicted_time_ms"
                    ]
                )

            )

        except Exception:

            pass


    # =====================================================
    # POST
    # =====================================================

    if request.method == "POST":

        query = request.form.get(
            "query",
            ""
        ).strip()


        if not query:

            result = {

                "error":
                    "Please enter an SQL query."

            }


            return render_template(

                "index.html",

                result=result,

                statistics=statistics,

                history=history,

                chart_labels=chart_labels,

                actual_times=actual_times,

                predicted_times=predicted_times,

                model_performance=model_performance

            )


        connection = None

        cursor = None


        try:

            # =================================================
            # CHECK MODELS
            # =================================================

            if model is None:

                raise Exception(
                    "XGBoost model is not loaded."
                )


            if anomaly_model is None:

                raise Exception(
                    "Anomaly model is not loaded."
                )


            # =================================================
            # DATABASE
            # =================================================

            connection = (
                get_database_connection()
            )


            cursor = (
                connection.cursor()
            )


            # =================================================
            # EXPLAIN ANALYZE
            # =================================================

            explain_query = (

                "EXPLAIN (ANALYZE, FORMAT TEXT) "

                +
                query

            )


            cursor.execute(
                explain_query
            )


            rows = cursor.fetchall()


            plan = "\n".join(

                row[0]

                for row in rows

            )


            # =================================================
            # PLANNING TIME
            # =================================================

            planning_match = re.search(

                r"Planning Time:\s*([\d.]+)\s*ms",

                plan,

                re.IGNORECASE

            )


            if planning_match:

                planning_time = float(

                    planning_match.group(1)

                )

            else:

                planning_time = 0.0


            # =================================================
            # EXECUTION TIME
            # =================================================

            execution_match = re.search(

                r"Execution Time:\s*([\d.]+)\s*ms",

                plan,

                re.IGNORECASE

            )


            if execution_match:

                actual_time = float(

                    execution_match.group(1)

                )

            else:

                actual_time = 0.0


            # =================================================
            # FEATURES
            # =================================================

            features = extract_features(

                query,

                planning_time

            )


            # =================================================
            # PREDICTION
            # =================================================

            predicted_time = (

                model.predict(
                    features
                )[0]

            )


            predicted_time = max(

                0,

                float(
                    predicted_time
                )

            )


            # =================================================
            # DIFFERENCE
            # =================================================

            difference = abs(

                actual_time
                -
                predicted_time

            )


            # =================================================
            # ANOMALY DETECTION
            # =================================================

            anomaly_features = (
                features.copy()
            )


            anomaly_features[
                "execution_time_ms"
            ] = actual_time


            try:

                anomaly_prediction = (

                    anomaly_model.predict(

                        anomaly_features

                    )[0]

                )

            except Exception:

                anomaly_prediction = 1


            if anomaly_prediction == -1:

                anomaly_status = (
                    "PERFORMANCE ANOMALY DETECTED"
                )

            else:

                anomaly_status = (
                    "NORMAL QUERY PERFORMANCE"
                )


            # =================================================
            # OPTIMIZATION
            # =================================================

            try:

                recommendations = (
                    analyze_query(
                        query
                    )
                )

            except Exception as error:

                recommendations = [

                    "Optimization analysis unavailable: "
                    +
                    str(error)

                ]


            # =================================================
            # PLAN ANALYSIS
            # =================================================

            plan_info = (
                analyze_execution_plan(
                    plan
                )
            )


            # =================================================
            # STATUS
            # =================================================

            if predicted_time == 0:

                performance_status = (
                    "Unable to evaluate performance."
                )

            elif (
                difference
                <
                predicted_time * 0.5
            ):

                performance_status = (
                    "Query performance is normal."
                )

            else:

                performance_status = (
                    "Query performance may be unusual."
                )


            # =================================================
            # SAVE
            # =================================================

            save_query_history(

                query,

                actual_time,

                predicted_time,

                anomaly_status

            )


            # =================================================
            # REFRESH
            # =================================================

            history = get_query_history()

            statistics = (
                get_workload_statistics()
            )


            chart_labels = []

            actual_times = []

            predicted_times = []


            for index, row in enumerate(
                history
            ):

                chart_labels.append(
                    "Query "
                    +
                    str(index + 1)
                )


                try:

                    actual_times.append(
                        float(
                            row[
                                "actual_time_ms"
                            ]
                        )
                    )


                    predicted_times.append(
                        float(
                            row[
                                "predicted_time_ms"
                            ]
                        )
                    )

                except Exception:

                    pass


            # =================================================
            # RESULT
            # =================================================

            result = {

                "predicted":
                    round(
                        predicted_time,
                        2
                    ),

                "actual":
                    round(
                        actual_time,
                        2
                    ),

                "difference":
                    round(
                        difference,
                        2
                    ),

                "planning_time":
                    round(
                        planning_time,
                        2
                    ),

                "status":
                    performance_status,

                "anomaly":
                    anomaly_status,

                "recommendations":
                    recommendations,

                "scan_types":
                    plan_info[
                        "scan_types"
                    ],

                "join_types":
                    plan_info[
                        "join_types"
                    ],

                "execution_plan":
                    plan

            }


        except Exception as error:

            result = {

                "error":
                    str(error)

            }


        finally:

            if cursor is not None:

                cursor.close()


            if connection is not None:

                connection.close()


    # =====================================================
    # RENDER
    # =====================================================

    return render_template(

        "index.html",

        result=result,

        statistics=statistics,

        history=history,

        chart_labels=chart_labels,

        actual_times=actual_times,

        predicted_times=predicted_times,

        model_performance=model_performance

    )


# =========================================================
# RUN
# =========================================================

if __name__ == "__main__":

    app.run(
        debug=True
    )