import os
from pathlib import Path
from dotenv import load_dotenv
from sqlalchemy import create_engine, text, URL

# Load environment variables
BASE_DIR = Path(__file__).resolve().parents[1]
load_dotenv(BASE_DIR / ".env")

# Configure database connection
database_url = URL.create(
    drivername="postgresql+psycopg2",
    username=os.getenv("DB_USER"),
    password=os.getenv("DB_PASSWORD"),
    host=os.getenv("DB_HOST"),
    port=int(os.getenv("DB_PORT", "5432")),
    database=os.getenv("DB_NAME")
)

# Create SQLAlchemy engine
engine = create_engine(database_url)


def test_connection():
    """Test the PostgreSQL database connection."""

    with engine.connect() as connection:
        result = connection.execute(
            text("SELECT current_database();")
        )

        print("Successfully connected to PostgreSQL!")
        print(f"Database: {result.scalar()}")


if __name__ == "__main__":
    test_connection()