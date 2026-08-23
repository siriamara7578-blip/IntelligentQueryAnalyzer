import pandas as pd

df = pd.read_csv("data/query_performance_dataset.csv")

print("Number of queries:", len(df))

print("\nColumns:")
print(df.columns.tolist())

print("\nDataset:")
print(df)

print("\nMissing values:")
print(df.isnull().sum())

print("\nExecution time statistics:")
print(df["execution_time_ms"].describe())