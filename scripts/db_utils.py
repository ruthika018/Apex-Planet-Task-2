import sqlite3

DATABASE_NAME = "task2_database.db"

def create_connection():
    """Create a connection to the SQLite database."""
    try:
        connection = sqlite3.connect(DATABASE_NAME)
        print("Database connection successful!")
        return connection
    except sqlite3.Error as error:
        print("Database connection failed:", error)
        return None

def close_connection(connection):
    """Close the database connection."""
    if connection:
        connection.close()
        print("Database connection closed.")

if _name_ == "_main_":
    conn = create_connection()
    close_connection(conn)
