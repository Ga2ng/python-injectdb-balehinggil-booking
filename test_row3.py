import mysql.connector

# DB Config (From .env)
DB_CONFIG = {
    'host': '127.0.0.1',
    'port': 3308,
    'user': 'root',
    'password': '',
    'database': 'apartement_db',
    'autocommit': False
}

conn = mysql.connector.connect(**DB_CONFIG)
cursor = conn.cursor()

sql_block = """
INSERT IGNORE INTO units (unit_number, rental_status, is_active, created_at, updated_at) VALUES ('B-26-18', 'vacant', 1, NOW(), NOW());
SET @unit_id = (SELECT id FROM units WHERE unit_number = 'B-26-18' LIMIT 1);
SET @user_id = COALESCE((SELECT id FROM users WHERE name = 'Farel' LIMIT 1), 1);
SET @payment_type_id = COALESCE((SELECT id FROM payment_types LIMIT 1), 1);
INSERT INTO guests (name, id_type, id_number, created_at, updated_at, total_orders)
SELECT 'Tri', 'KTP', '3524072801960001', NOW(), NOW(), 1
WHERE NOT EXISTS (SELECT 1 FROM guests WHERE id_number = '3524072801960001');
SET @guest_id = (SELECT id FROM guests WHERE id_number = '3524072801960001' LIMIT 1);
INSERT INTO bookings (
    booking_number, unit_id, guest_id, user_id, booking_by, 
    guest_name, check_in_date, check_out_date, stay_type, number_of_guests, total_nights, 
    status, subtotal, total_amount, currency, source, payment_type_id, created_at, updated_at
) VALUES (
    'INV-TEST-2', @unit_id, @guest_id, @user_id, @user_id, 
    'Tri', '2026-06-01', '2026-06-02', 'daily', 1, 1, 
    'checked_out', 275000, 275000, 'IDR', 'migration', @payment_type_id, NOW(), NOW()
);
"""

try:
    conn.start_transaction()
    for statement in sql_block.split(';'):
        statement = statement.strip()
        if statement and not statement.startswith('--'):
            print("EXECUTING:", statement)
            cursor.execute(statement)
            if 'SET @unit_id' in statement:
                cursor.execute("SELECT @unit_id")
                print("GOT UNIT ID:", cursor.fetchone())
    conn.commit()
    print("SUCCESS")
except Exception as e:
    conn.rollback()
    print("ERROR DB:", e)
