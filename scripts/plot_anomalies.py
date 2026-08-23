import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv(
    "results/anomaly_detection_results.csv"
)

normal = df[
    df["anomaly_label"] == "Normal"
]

anomalies = df[
    df["anomaly_label"] == "Anomaly"
]

plt.figure(figsize=(10, 6))

plt.scatter(
    normal.index,
    normal["execution_time_ms"],
    label="Normal"
)

plt.scatter(
    anomalies.index,
    anomalies["execution_time_ms"],
    label="Anomaly"
)

plt.xlabel("Query Index")
plt.ylabel("Execution Time (ms)")

plt.title(
    "SQL Query Performance Anomaly Detection"
)

plt.legend()

plt.tight_layout()

plt.savefig(
    "results/anomaly_detection_graph.png",
    dpi=300
)

plt.show()

print("Anomaly graph created successfully!")