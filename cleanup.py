import mysql.connector

conn = mysql.connector.connect(host='127.0.0.1', port=3308, user='root', password='', database='apartement_db')
cursor = conn.cursor()
cursor.execute("DELETE FROM bookings WHERE source = 'migration'")
cursor.execute("DELETE FROM activity_logs WHERE source = 'migration'")
conn.commit()
print('Cleaned up partially injected rows!')
