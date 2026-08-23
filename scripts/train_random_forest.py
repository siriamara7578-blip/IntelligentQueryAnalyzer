import pandas as pd
import numpy as np
import joblib

from sklearn.ensemble import RandomForestRegressor
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score


# Load training data
X_train = pd.read_csv("data/X_train.csv")
X_test = pd.read_csv("data/X_test.csv")

y_train = pd.read_csv("data/y_train.csv").squeeze()
y_test = pd.read_csv("data/y_test.csv").squeeze()


# Create Random Forest model
model = RandomForestRegressor(
    n_estimators=100,
    random_state=42,
    n_jobs=-1
)


# Train model
model.fit(X_train, y_train)


# Predict execution time
predictions = model.predict(X_test)


# Calculate metrics
mae = mean_absolute_error(
    y_test,
    predictions
)

rmse = np.sqrt(
    mean_squared_error(
        y_test,
        predictions
    )
)

r2 = r2_score(
    y_test,
    predictions
)


# Display results
print("Random Forest Results")
print("---------------------")

print("MAE:", mae)
print("RMSE:", rmse)
print("R2 Score:", r2)


# Save model
joblib.dump(
    model,
    "models/random_forest_model.pkl"
)

print()
print("Random Forest model saved successfully!")