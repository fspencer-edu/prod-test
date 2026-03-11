import psycopg2
import os

def get_db_connect():
    return psycopg2.connect(
        host=os.getenv("DB_HOST"),
        databse="postgres",
        user="postgres",
        password="postgres"
    )
    
def add(a, b):
    return a + b

def multiply(a, b):
    return a * b

if __name__ == "__main__":
    print("add:", add(2, 3))
    print("multiply:", multiply(2, 3))