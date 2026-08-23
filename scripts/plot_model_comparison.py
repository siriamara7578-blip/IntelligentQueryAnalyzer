import pandas as pd
import matplotlib.pyplot as plt

# Load model results
df = pd.read_csv("results/model_comparison.csv")

# Print results
print(df)

# Plot MAE
plt.figure(figsize=(10, 6))

plt.bar(
    df["Model"],
    df["MAE"]
)

plt.xlabel("Machine Learning Model")
plt.ylabel("Mean Absolute Error (ms)")
plt.title("Model Comparison - MAE")

plt.xticks(rotation=20)

plt.tight_layout()

plt.savefig(
    "results/model_mae_comparison.png",
    dpi=300
)

plt.show()

print("MAE graph created successfully!")