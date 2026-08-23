import pandas as pd
import matplotlib.pyplot as plt
import joblib

# Load test data
X_test = pd.read_csv("data/X_test.csv")
y_test = pd.read_csv("data/y_test.csv").squeeze()

# Load XGBoost model
model = joblib.load(
    "models/xgboost_model.pkl"
)

# Predict execution time
predictions = model.predict(X_test)

# Create graph
plt.figure(figsize=(8, 6))

plt.scatter(
    y_test,
    predictions
)

# Perfect prediction line
minimum = min(y_test.min(), predictions.min())
maximum = max(y_test.max(), predictions.max())

plt.plot(
    [minimum, maximum],
    [minimum, maximum]
)

plt.xlabel("Actual Execution Time (ms)")
plt.ylabel("Predicted Execution Time (ms)")

plt.title(
    "Actual vs Predicted Query Execution Time"
)

plt.tight_layout()

# Save graph
plt.savefig(
    "results/actual_vs_predicted.png",
    dpi=300
)

plt.show()

print("Actual vs Predicted graph created successfully!")