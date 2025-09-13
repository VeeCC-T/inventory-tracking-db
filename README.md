# Inventory Tracking Database

## Overview
This is a simple **Inventory Tracking Database** implemented using MySQL.  
It includes four main tables:

- `Categories` – categorizes products  
- `Suppliers` – stores supplier information  
- `Products` – stores product details including stock and supplier  
- `Stock_Transactions` – tracks inventory movements (IN/OUT)  

## Database Schema

### Categories
- `category_id` (Primary Key)  
- `name` (UNIQUE, NOT NULL)

### Suppliers
- `supplier_id` (Primary Key)  
- `name` (NOT NULL)  
- `email` (UNIQUE)  
- `phone`

### Products
- `product_id` (Primary Key)  
- `name` (NOT NULL)  
- `category_id` (Foreign Key → Categories.category_id)  
- `supplier_id` (Foreign Key → Suppliers.supplier_id)  
- `price` (DECIMAL, NOT NULL)  
- `stock` (default 0)

### Stock_Transactions
- `transaction_id` (Primary Key)  
- `product_id` (Foreign Key → Products.product_id)  
- `transaction_type` (ENUM: 'IN', 'OUT')  
- `quantity` (NOT NULL)  
- `transaction_date` (DATETIME, NOT NULL)

## How to Run

1. Open **MySQL Workbench** or any MySQL client.  
2. Open `inventory_tracking.sql`.  
3. Execute each section **step by step** in this order:

   - Step 1: Create database  
   - Step 2: Create tables  
   - Step 3: Insert Categories  
   - Step 4: Insert Suppliers  
   - Step 5: Insert Products  
   - Step 6: Insert Stock_Transactions  

4. Use `SELECT * FROM <table>` to verify data.  
5. Database is ready to use after all inserts.

## Notes
- Foreign key constraints ensure data integrity.  
- Sample data is included for testing purposes.  
- `DATETIME` is used for transaction dates.
