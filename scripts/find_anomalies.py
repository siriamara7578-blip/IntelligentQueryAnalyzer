import pandas as pd

df = pd.read_csv(
    "results/anomaly_detection_results.csv"
)

anomalies = df[
    df["anomaly_label"] == "Anomaly"
]

anomalies = anomalies.sort_values(
    "execution_time_ms",
    ascending=False
)

print("Detected Anomalies")
print("==================")

print(
    anomalies.to_string(index=False)
)

print()

print(
    "Total anomalies:",
    len(anomalies)
)