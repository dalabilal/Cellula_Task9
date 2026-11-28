import json, joblib
import pandas as pd
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score

model = joblib.load("models/model.pkl")
df = pd.read_csv("data/processed/test.csv")
X, y = df.drop(columns=["price"]), df["price"]
pred = model.predict(X)

mse = mean_squared_error(y, pred)
metrics = {"MAE": mean_absolute_error(y, pred), "MSE": mse,
           "RMSE": mse ** 0.5, "R2": r2_score(y, pred)}
json.dump(metrics, open("reports/metrics.json", "w"), indent=2)

plt.scatter(y, pred, alpha=0.4)
plt.xlabel("Actual"); plt.ylabel("Predicted")
plt.savefig("reports/pred_vs_actual.png")
print(metrics)