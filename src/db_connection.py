import os

import psycopg2


# Connect using database settings from environment variables
def get_connection():
    return psycopg2.connect(
        host=os.getenv('DB_HOST', 'localhost'),
        port=os.getenv('DB_PORT', '5432'),
        dbname=os.getenv('DB_NAME', 'financial_platform'),
        user=os.getenv('DB_USER', 'postgres'),
        password=os.environ['DB_PASSWORD']
    )
