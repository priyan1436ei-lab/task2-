import sqlite3

conn = sqlite3.connect('users.db')
cursor = conn.cursor()

# FIXED: "IF NOT EXISTS" prevents the error if the table is already there!
cursor.execute('CREATE TABLE IF NOT EXISTS users (id INTEGER, name TEXT)')

# Delete old data so we always have Alice
cursor.execute('DELETE FROM users')
cursor.execute('INSERT INTO users VALUES (1, "Alice")')

conn.commit()
conn.close()

print("Database ready! User 'Alice' is in the database.")