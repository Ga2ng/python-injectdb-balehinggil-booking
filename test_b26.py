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

try:
    conn = mysql.connector.connect(**DB_CONFIG)
    cursor = conn.cursor(dictionary=True)
    
    # Check if unit exists
    cursor.execute("SELECT * FROM units WHERE unit_number = 'B-26-18'")
    res = cursor.fetchall()
    print("EXISTING B-26-18:", res)
    
    # Try inserting without IGNORE to catch the real error
    cursor.execute("INSERT INTO units (unit_number, rental_status, is_active, created_at, updated_at) VALUES ('B-26-18', 'vacant', 1, NOW(), NOW())")
    conn.commit()
    print("INSERT SUCCESS!")
    
except Exception as e:
    print("ERROR:", e)
