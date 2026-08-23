import pandas as pd
import joblib

from sklearn.ensemble import IsolationForest


# Load query dataset
df = pd.read_csv(
    "data/query_features.csv"
)

# Features for anomaly detection
features = [
    "query_length",
    "number_of_joins",
    "number_of_where",
    "number_of_group_by",
    "number_of_order_by",
    "number_of_aggregations",
    "number_of_tables",
    "planning_time_ms",
    "execution_time_ms"
]

X = df[features].dropna()


# Create Isolation Forest model
model = IsolationForest(
    contamination=0.10,
    random_state=42
)


# Train anomaly detection model
model.fit(X)


# Predict anomalies
X["anomaly"] = model.predict(X)


# Convert result
X["anomaly_label"] = X["anomaly"].map({
    1: "Normal",
    -1: "Anomaly"
})


# Save results
X.to_csv(
    "results/anomaly_detection_results.csv",
    index=False
)


# Save model
joblib.dump(
    model,
    "models/isolation_forest_model.pkl"
)


# Display results
print("Anomaly detection completed!")
print()

print(
    X["anomaly_label"].value_counts()
)

print()

print(
    "Results saved to:"
)

print(
    "results/anomaly_detection_results.csv"
)

print()

print(
    "Model saved to:"
)

print(
    "models/isolation_forest_model.pkl"
)