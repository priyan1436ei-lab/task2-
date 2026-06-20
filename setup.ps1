# Ensure we are in the right place
$folder = "C:\Users\priya\jjj-project\task 2\CodeAlpha_Secure_Coding_Review"
New-Item -ItemType Directory -Force -Path $folder | Out-Null
Set-Location $folder

# Create vulnerable_app.py
@"
import sqlite3
import os

API_KEY = "sk-1234567890abcdef"

def get_user_profile(user_id):
    conn = sqlite3.connect('users.db')
    cursor = conn.cursor()
    query = "SELECT * FROM users WHERE id = " + user_id
    cursor.execute(query)
    return cursor.fetchone()

def save_password(password):
    with open("passwords.txt", "a") as f:
        f.write(password + "\n")
    print("Password saved!")

if __name__ == "__main__":
    user_id = input("Enter user ID: ")
    print(get_user_profile(user_id))
"@ | Out-File -FilePath vulnerable_app.py -Encoding utf8

# Create secure_app.py
@"
import sqlite3
import os
import hashlib

API_KEY = os.getenv("API_KEY", "loaded-from-env")

def get_user_profile(user_id):
    conn = sqlite3.connect('users.db')
    cursor = conn.cursor()
    query = "SELECT * FROM users WHERE id = ?"
    cursor.execute(query, (user_id,))
    return cursor.fetchone()

def save_password(password):
    hashed = hashlib.sha256(password.encode()).hexdigest()
    with open("passwords.txt", "a") as f:
        f.write(hashed + "\n")
    print("Password securely hashed!")

if __name__ == "__main__":
    try:
        user_id = input("Enter user ID: ")
        if not user_id.isdigit():
            print("Invalid ID format. Please enter numbers only.")
        else:
            print(get_user_profile(user_id))
    except Exception as e:
        print("An error occurred.")
"@ | Out-File -FilePath secure_app.py -Encoding utf8

# Create setup_db.py
@"
import sqlite3

conn = sqlite3.connect('users.db')
cursor = conn.cursor()
cursor.execute('CREATE TABLE IF NOT EXISTS users (id INTEGER, name TEXT)')
cursor.execute('DELETE FROM users')
cursor.execute('INSERT INTO users VALUES (1, "Alice")')
conn.commit()
conn.close()
print("Database ready! User 'Alice' is in the database.")
"@ | Out-File -FilePath setup_db.py -Encoding utf8

# Run database setup
python setup_db.py

# Run Bandit on vulnerable code
python -m bandit vulnerable_app.py

# Instructions
Write-Host "`n============================================"
Write-Host "✅ All files created and scanned!"
Write-Host "============================================"
Write-Host "Now run these commands manually:"
Write-Host ""
Write-Host "1. python vulnerable_app.py"
Write-Host "   (Type: 1 OR 1=1  → see the crash)"
Write-Host ""
Write-Host "2. python secure_app.py"
Write-Host "   (Type: 1 OR 1=1  → see 'Invalid ID format')"
Write-Host ""
Write-Host "3. python -m bandit secure_app.py"
Write-Host "   (Shows 'No issues identified')"
Write-Host "============================================"