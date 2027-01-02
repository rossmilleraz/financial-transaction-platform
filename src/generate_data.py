import random
from datetime import datetime, timedelta, timezone
from decimal import Decimal

from psycopg2.extras import execute_values

from db_connection import get_connection


TRANSACTION_COUNT = 10000
BATCH_SIZE = 1000


def main():
    connection = get_connection()
    try:
        with connection:
            with connection.cursor() as cursor:
                # Get existing accounts and merchants
                cursor.execute("SELECT account_id FROM accounts WHERE account_status = 'active'")
                accounts = [row[0] for row in cursor.fetchall()]
                cursor.execute('SELECT merchant_id, country FROM merchants')
                merchants = cursor.fetchall()

                if not accounts or not merchants:
                    raise ValueError('Run the sample data SQL file first.')

                # Generate and insert transactions in batches
                now = datetime.now(timezone.utc)
                for start in range(0, TRANSACTION_COUNT, BATCH_SIZE):
                    batch = []
                    for _ in range(min(BATCH_SIZE, TRANSACTION_COUNT - start)):
                        merchant_id, country = random.choice(merchants)
                        batch.append((
                            random.choice(accounts),
                            merchant_id,
                            Decimal(random.randint(100, 100000)) / 100,
                            'CAD' if country == 'CA' else 'USD',
                            random.choices(['approved', 'declined', 'pending'], weights=[90, 8, 2])[0],
                            now - timedelta(seconds=random.randint(0, 30 * 86400))
                        ))

                    execute_values(cursor, '''
                        INSERT INTO transactions
                        (account_id, merchant_id, amount, currency, status, transaction_time)
                        VALUES %s
                    ''', batch, page_size=BATCH_SIZE)

        print(f'Inserted {TRANSACTION_COUNT} transactions.')
    finally:
        connection.close()


if __name__ == '__main__':
    main()
