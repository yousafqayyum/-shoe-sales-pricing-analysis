"""
Shoe sales 2018 - data quality checks and cleaning.

Reads the raw e-commerce dataset, reports blanks/duplicates, removes
duplicates, fixes price formats, and saves the cleaned file.
Optionally loads the cleaned data into PostgreSQL for analysis.
"""

import os

import pandas as pd

RAW_PATH = "data/shoes-sales-ecommerce2018.csv"
CLEAN_PATH = "data/cleaned_shoes_sales_2018.csv"
PRICE_COLS = [
    "Unit_Price",
    "Discount",
    "Discount_Def",
    "Price_excluding_KDV",
    "Total_cost",
]


def load_raw(path: str = RAW_PATH) -> pd.DataFrame:
    return pd.read_csv(path, encoding="unicode_escape", sep=";", on_bad_lines="skip")


def quality_report(df: pd.DataFrame) -> None:
    print("=== DATASET SHAPE ===")
    print(df.shape)

    print("\n=== BLANKS PER COLUMN ===")
    blanks = pd.DataFrame(
        {
            "Blank Count": df.isnull().sum(),
            "Blank %": (df.isnull().sum() / len(df) * 100).round(2),
        }
    )
    print(blanks[blanks["Blank Count"] > 0].sort_values("Blank %", ascending=False))

    print("\n=== DATA TYPES ===")
    print(df.dtypes)

    print("\n=== DUPLICATES ===")
    print(f"Duplicate rows: {df.duplicated().sum()}")


def clean(df: pd.DataFrame) -> pd.DataFrame:
    # Step 1: remove duplicates.
    df = df.drop_duplicates()

    # Step 2: blank customer IDs are guest checkouts.
    df["Customer Id"] = df["Customer Id"].fillna("Guest").astype(str)

    # Step 3: prices are text with comma decimal separators; convert to numbers.
    for col in PRICE_COLS:
        clean_text = df[col].astype(str).str.replace(",", ".")
        df[col] = pd.to_numeric(clean_text, errors="coerce").fillna(0)

    return df


def load_to_postgres(df: pd.DataFrame) -> None:
    """Load the cleaned data into PostgreSQL.

    Set the DATABASE_URL environment variable first, for example:
    postgresql://postgres:<password>@localhost:5432/project2
    """
    from sqlalchemy import create_engine

    engine = create_engine(os.environ["DATABASE_URL"])
    df.to_sql("shoes_sales_2018", engine, if_exists="replace", index=False)
    print("Loaded into PostgreSQL table 'shoes_sales_2018'.")


if __name__ == "__main__":
    raw = load_raw()
    quality_report(raw)

    cleaned = clean(raw)
    print("\n=== CLEANED DATASET SHAPE ===")
    print(cleaned.shape)
    print("Blanks left:")
    print(cleaned.isnull().sum()[cleaned.isnull().sum() > 0])
    print(f"Duplicate rows left: {cleaned.duplicated().sum()}")

    cleaned.to_csv(CLEAN_PATH, index=False)
    print(f"Clean file saved to {CLEAN_PATH}")
