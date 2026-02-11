import argparse
import random
import time
import pymssql
from datetime import datetime

# Connection settings
SERVER = 'localhost'
PORT = '1433'
USER = 'sa'
PASSWORD = 'My_secure_password123'
DATABASE = 'demo'

def get_connection():
    return pymssql.connect(server=SERVER, port=PORT, user=USER, password=PASSWORD, database=DATABASE)

def generate_customer():
    first_names = ['John', 'Jane', 'Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank']
    last_names = ['Doe', 'Smith', 'Johnson', 'Williams', 'Brown', 'Jones', 'Miller', 'Davis']
    domains = ['example.com', 'test.co', 'demo.org', 'mail.net']
    
    first = random.choice(first_names)
    last = random.choice(last_names)
    email = f"{first.lower()}.{last.lower()}.{random.randint(100,999)}@{random.choice(domains)}"
    
    return first, last, email

def generate_product():
    adjectives = ['Premium', 'Standard', 'Basic', 'Deluxe', 'Super', 'Ultra']
    nouns = ['Widget', 'Gadget', 'Tool', 'Device', 'Machine', 'System']
    
    sku = f"SKU-{random.randint(1000, 9999)}"
    name = f"{random.choice(adjectives)} {random.choice(nouns)}"
    price = round(random.uniform(10.0, 500.0), 2)
    
    return sku, name, price

def insert_data(conn, count):
    cursor = conn.cursor()
    
    print(f"Generating {count} sets of data...")
    
    for _ in range(count):
        # Insert Customer
        first, last, email = generate_customer()
        cursor.execute("INSERT INTO dbo.customers (first_name, last_name, email) VALUES (%s, %s, %s)", 
                       (first, last, email))
        conn.commit()
        
        # Get Customer ID
        cursor.execute("SELECT TOP 1 customer_id FROM dbo.customers ORDER BY customer_id DESC")
        customer_id = cursor.fetchone()[0]
        
        # Insert Product (20% chance)
        if random.random() < 0.2:
            sku, name, price = generate_product()
            cursor.execute("INSERT INTO dbo.products (sku, name, price) VALUES (%s, %s, %s)", 
                           (sku, name, price))
            conn.commit()
            
        # Get random product
        cursor.execute("SELECT TOP 1 product_id, price FROM dbo.products ORDER BY NEWID()")
        prod_row = cursor.fetchone()
        if not prod_row:
            # Fallback if no products
            continue
            
        product_id, price = prod_row
        
        # Insert Order
        order_total = price # Simple logic
        status = random.choice(['NEW', 'PROCESSING', 'COMPLETED', 'CANCELLED'])
        cursor.execute("INSERT INTO dbo.orders (customer_id, order_total, status) VALUES (%s, %s, %s)", 
                       (customer_id, order_total, status))
        conn.commit()
        
        # Get Order ID
        cursor.execute("SELECT TOP 1 order_id FROM dbo.orders ORDER BY order_id DESC")
        order_id = cursor.fetchone()[0]
        
        # Insert Order Item
        quantity = random.randint(1, 5)
        cursor.execute("INSERT INTO dbo.order_items (order_id, product_id, quantity, price) VALUES (%s, %s, %s, %s)", 
                       (order_id, product_id, quantity, price))
        conn.commit()
        
        print(f"Inserted: Customer {customer_id}, Order {order_id}")
        time.sleep(0.1) # Simulate delay

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description='Generate mock data for MSSQL CDC demo')
    parser.add_argument('--count', type=int, default=10, help='Number of cycles to generate')
    args = parser.parse_args()
    
    try:
        conn = get_connection()
        print("Connected to MSSQL.")
        insert_data(conn, args.count)
        conn.close()
        print("Done.")
    except Exception as e:
        print(f"Error: {e}")
        print("Ensure MSSQL is running and pymssql is installed (pip install pymssql)")
