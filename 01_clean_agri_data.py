
import pandas as pd
import numpy as np
import os

file_path = "data/ICRISAT-District Level Data.xlsx"

df = pd.read_excel(file_path)

print("✅ File loaded successfully!")
print("Shape before cleaning:", df.shape)


df.columns = df.columns.str.strip().str.lower().str.replace(
    " ", "_").str.replace("(", "").str.replace(")", "")

missing = df.isnull().sum()
print("\nMissing values before cleaning:\n", missing[missing > 0])


df = df.fillna(0)


for col in df.columns:
    if "area" in col and "1000" in col:
        df[col] = df[col] * 1000
    if "production" in col and "1000" in col:
        df[col] = df[col] * 1000


crops = [
    "rice", "wheat", "maize", "oilseeds", "cotton",
    "soybean", "sugarcane", "groundnut", "sunflower"
]

for crop in crops:
    area_col = f"{crop}_area_1000_ha" if f"{crop}_area_1000_ha" in df.columns else f"{crop}_area"
    prod_col = f"{crop}_production_1000_tons" if f"{crop}_production_1000_tons" in df.columns else f"{crop}_production"
    yield_col = f"{crop}_yield_kg_per_ha"

    if area_col in df.columns and prod_col in df.columns:
        df[yield_col] = np.where(
            df[area_col] != 0, (df[prod_col] * 1000) / df[area_col], 0
        )


df.drop_duplicates(inplace=True)


expected_cols = ["dist_code", "year", "state_code", "state_name", "dist_name"]
for col in expected_cols:
    if col not in df.columns:
        print(f"⚠️ Warning: Missing column '{col}'")


output_file = "cleaned_agri_data.csv"
df.to_csv(output_file, index=False)

print("\n✅ Cleaned dataset saved as:", output_file)
print("Shape after cleaning:", df.shape)

print("\nSample rows:\n", df.head(5))
