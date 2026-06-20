import sqlite3
import os

# BUG 1: Hardcoded secret (Bandit B105)
API_KEY = "sk-1234567890abcdef"

def get_user_profile(user_id):
    # BUG 2: SQL Injection (Bandit B608)
    conn = sqlite3.connect('users.db')
    cursor = conn.cursor()
    query = "SELECT * FROM users WHERE id = " + user_id   # <-- UNSAFE!
    cursor.execute(query)
    return cursor.fetchone()

def save_password(password):
    # BUG 3: Plaintext password storage
    with open("passwords.txt", "a") as f:
        f.write(password + "\n")
    print("Password saved!")

if __name__ == "__main__":
    user_id = input("Enter user ID: ")
    print(get_user_profile(user_id))