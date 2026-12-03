import pandas as pd

for name, df in pd.read_excel("result.xlsx", sheet_name=None).items():
    df.to_csv(f"exce/{name}.csv", index=False, encoding="utf-8-sig")
