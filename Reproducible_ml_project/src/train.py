import yaml, joblib, mlflow, mlflow.sklearn
import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestRegressor
from sklearn.linear_model import LinearRegression
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score

p = yaml.safe_load(open("config/params.yaml"))
df = pd.read_csv("data/processed/clean.csv")
X, y = df.drop(columns=["price"]), df["price"]
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=p["test_size"], random_state=p["seed"])

m = p["model"]
if m["type"] == "random_forest":
    model = RandomForestRegressor(n_estimators=m["n_estimators"],
                                  max_depth=m["max_depth"],
                                  random_state=p["seed"])
else:
    model = LinearRegression()

mlflow.set_experiment("house-price")
with mlflow.start_run():
    mlflow.log_params(m)
    mlflow.log_param("seed", p["seed"])
    model.fit(X_train, y_train)
    pred = model.predict(X_test)
    mse = mean_squared_error(y_test, pred)
    mlflow.log_metrics({"MAE": mean_absolute_error(y_test, pred),
                        "MSE": mse, "RMSE": mse ** 0.5,
                        "R2": r2_score(y_test, pred)})
    mlflow.sklearn.log_model(model, name="model", skops_trusted_types=["sklearn.tree._tree.Tree"])

joblib.dump(model, "models/model.pkl")
X_test.assign(price=y_test).to_csv("data/processed/test.csv", index=False)