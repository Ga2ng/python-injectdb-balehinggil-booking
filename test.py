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
try:
    cursor.execute("INSERT IGNORE INTO units (unit_number, rental_status, is_active, created_at, updated_at) VALUES ('B-27-28', 'vacant', 1, NOW(), NOW())")
    cursor.execute("SET @unit_id = (SELECT id FROM units WHERE unit_number = 'B-27-28' LIMIT 1)")
    cursor.execute("SELECT @unit_id as uid")
    res = cursor.fetchone()
    print("UNIT ID ADALAH:", res)
    conn.commit()
except Exception as e:
    print("ERROR:", e)
