import pandas as pd
from sklearn.model_selection import train_test_split

# Load dataset
df = pd.read_csv("data/query_features.csv")

# Remove rows with missing values
df = df.dropna()

# Features used by the ML model
features = [
    "query_length",
    "number_of_joins",
    "number_of_where",
    "number_of_group_by",
    "number_of_order_by",
    "number_of_aggregations",
    "number_of_tables",
    "planning_time_ms"
]

# Input data
X = df[features]

# Target
y = df["execution_time_ms"]

# Split dataset
X_train, X_test, y_train, y_test = train_test_split(
    X,
    y,
    test_size=0.20,
    random_state=42
)

print("Dataset preparation completed!")

print("Total records:", len(df))
print("Training records:", len(X_train))
print("Testing records:", len(X_test))

print("\nFeatures:")
print(features)

# Save training and testing data
X_train.to_csv(
    "data/X_train.csv",
    index=False
)

X_test.to_csv(
    "data/X_test.csv",
    index=False
)

y_train.to_csv(
    "data/y_train.csv",
    index=False
)

y_test.to_csv(
    "data/y_test.csv",
    index=False
)

print("\nTraining and testing datasets saved successfully!")