import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv(
    "results/model_comparison.csv"
)

plt.figure(figsize=(10, 6))

plt.bar(
    df["Model"],
    df["R2"]
)

plt.xlabel("Machine Learning Model")
plt.ylabel("R² Score")
plt.title("Model Comparison - R² Score")

plt.xticks(rotation=20)

plt.tight_layout()

plt.savefig(
    "results/model_r2_comparison.png",
    dpi=300
)

plt.show()

print("R2 graph created successfully!")