import pandas as pd

df = pd.read_csv("data/raw/data.csv")
df = df[df["price"] > 0]                      # remove invalid prices
df = df.drop(columns=["date", "street", "country", "statezip", "city"])
df = df.dropna()
df.to_csv("data/processed/clean.csv", index=False)
print("Saved", df.shape)