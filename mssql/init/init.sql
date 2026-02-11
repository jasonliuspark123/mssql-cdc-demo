-- Create demo database and enable CDC.
CREATE DATABASE demo;
GO

USE demo;
GO

EXEC sys.sp_cdc_enable_db;
GO

-- Create sample tables.
CREATE TABLE dbo.customers (
  customer_id INT IDENTITY(1,1) PRIMARY KEY,
  first_name NVARCHAR(50) NOT NULL,
  last_name NVARCHAR(50) NOT NULL,
  email NVARCHAR(200) NOT NULL,
  created_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

CREATE TABLE dbo.orders (
  order_id INT IDENTITY(1,1) PRIMARY KEY,
  customer_id INT NOT NULL,
  order_total DECIMAL(10,2) NOT NULL,
  status NVARCHAR(20) NOT NULL,
  created_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
GO

CREATE TABLE dbo.order_items (
  order_item_id INT IDENTITY(1,1) PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  price DECIMAL(10,2) NOT NULL
);
GO

CREATE TABLE dbo.products (
  product_id INT IDENTITY(1,1) PRIMARY KEY,
  sku NVARCHAR(50) NOT NULL,
  name NVARCHAR(200) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  active BIT NOT NULL DEFAULT 1
);
GO

-- Enable CDC for each table.
EXEC sys.sp_cdc_enable_table @source_schema = N'dbo', @source_name = N'customers', @role_name = NULL;
GO
EXEC sys.sp_cdc_enable_table @source_schema = N'dbo', @source_name = N'orders', @role_name = NULL;
GO
EXEC sys.sp_cdc_enable_table @source_schema = N'dbo', @source_name = N'order_items', @role_name = NULL;
GO
EXEC sys.sp_cdc_enable_table @source_schema = N'dbo', @source_name = N'products', @role_name = NULL;
GO

-- Seed sample data.
INSERT INTO dbo.customers (first_name, last_name, email)
VALUES
  ('Jane', 'Doe', 'jane.doe@example.com'),
  ('John', 'Smith', 'john.smith@example.com');
GO

INSERT INTO dbo.products (sku, name, price)
VALUES
  ('SKU-001', 'Coffee Beans', 12.50),
  ('SKU-002', 'Espresso Machine', 249.00);
GO

INSERT INTO dbo.orders (customer_id, order_total, status)
VALUES
  (1, 12.50, 'NEW'),
  (2, 249.00, 'NEW');
GO

INSERT INTO dbo.order_items (order_id, product_id, quantity, price)
VALUES
  (1, 1, 1, 12.50),
  (2, 2, 1, 249.00);
GO
