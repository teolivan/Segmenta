from pathlib import Path

import pandas as pd
from sqlalchemy import text

from database import engine


BASE_DIR = Path(__file__).resolve().parents[1]

DATA_PATH = (
    BASE_DIR / "data" / "raw" / "online_retail_II.xlsx"
)


def load_dataset():
    """Load all worksheets from the Excel dataset."""

    print("Loading dataset...")

    sheets = pd.read_excel(
        DATA_PATH,
        sheet_name=None,
        engine="openpyxl"
    )

    df = pd.concat(sheets.values(), ignore_index=True)

    print(f"Loaded {len(df):,} records.")

    return df


def prepare_dataset(df):
    """Standardize column names and data types."""

    df = df.rename(columns={
        "Invoice": "invoice_id",
        "StockCode": "stock_code",
        "Description": "description",
        "Quantity": "quantity",
        "InvoiceDate": "invoice_date",
        "Price": "unit_price",
        "Customer ID": "customer_id",
        "Country": "country"
    })

    df["invoice_id"] = df["invoice_id"].astype("string")
    df["stock_code"] = df["stock_code"].astype("string")
    df["customer_id"] = df["customer_id"].astype("Int64")
    df["invoice_date"] = pd.to_datetime(df["invoice_date"])

    return df


def save_to_database(df):
    """Insert raw transaction data into PostgreSQL."""

    print("Importing data into PostgreSQL...")

    with engine.begin() as connection:
        df.to_sql(
            name="raw_transactions",
            con=connection,
            schema="public",
            if_exists="fail",
            index=False,
            chunksize=5000,
            method="multi"
        )

    print("Data imported successfully!")


def verify_import():
    """Verify the number of imported records."""

    with engine.connect() as connection:
        result = connection.execute(
            text("SELECT COUNT(*) FROM public.raw_transactions;")
        )

        print(f"Database records: {result.scalar():,}")


def main():
    df = load_dataset()
    df = prepare_dataset(df)

    save_to_database(df)
    verify_import()


if __name__ == "__main__":
    main()