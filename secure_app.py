import sqlite3
import os
import hashlib

# FIX 1: Use environment variable (simulated)
API_KEY = os.getenv("API_KEY", "loaded-from-env")

def get_user_profile(user_id):
    conn = sqlite3.connect('users.db')
    cursor = conn.cursor()
    # FIX 2: Parameterized query to prevent SQL Injection
    query = "SELECT * FROM users WHERE id = ?"
    cursor.execute(query, (user_id,))
    return cursor.fetchone()

def save_password(password):
    # FIX 3: Hash the password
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