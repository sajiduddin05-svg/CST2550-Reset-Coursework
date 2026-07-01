
-- Step 1: Create Database
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'SupermarketDB')
BEGIN
    CREATE DATABASE SupermarketDB;
    PRINT 'Database SupermarketDB created successfully!';
END
ELSE
BEGIN
    PRINT 'Database SupermarketDB already exists.';
END
 
GO
 
USE SupermarketDB;
 
GO
 
-- Step 2: Drop existing tables (if needed for fresh start)
IF OBJECT_ID('dbo.SaleItems', 'U') IS NOT NULL DROP TABLE dbo.SaleItems;
IF OBJECT_ID('dbo.Sales', 'U') IS NOT NULL DROP TABLE dbo.Sales;
IF OBJECT_ID('dbo.Products', 'U') IS NOT NULL DROP TABLE dbo.Products;
IF OBJECT_ID('dbo.Categories', 'U') IS NOT NULL DROP TABLE dbo.Categories;
IF OBJECT_ID('dbo.Suppliers', 'U') IS NOT NULL DROP TABLE dbo.Suppliers;
 
GO
 
-- Step 3: Create Categories Table
CREATE TABLE Categories (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL UNIQUE,
    Description NVARCHAR(500)
);
 
PRINT 'Table Categories created successfully!';
 
GO
 
-- Step 4: Create Suppliers Table
CREATE TABLE Suppliers (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(150) NOT NULL UNIQUE,
    ContactPerson NVARCHAR(100),
    Phone NVARCHAR(20),
    Email NVARCHAR(100),
    Address NVARCHAR(500)
);
 
PRINT 'Table Suppliers created successfully!';
 
GO
 
-- Step 5: Create Products Table
CREATE TABLE Products (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(255) NOT NULL,
    Barcode NVARCHAR(50) NOT NULL UNIQUE,
    Price DECIMAL(10, 2) NOT NULL CHECK (Price > 0),
    QuantityInStock INT NOT NULL CHECK (QuantityInStock >= 0),
    CategoryId INT NOT NULL,
    SupplierId INT NOT NULL,
    ExpiryDate DATETIME NOT NULL,
    CreatedDate DATETIME DEFAULT GETDATE(),
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (CategoryId) REFERENCES Categories(Id),
    FOREIGN KEY (SupplierId) REFERENCES Suppliers(Id)
);
 
PRINT 'Table Products created successfully!';
 
GO
 
-- Step 6: Create Sales Table
CREATE TABLE Sales (
    Id INT PRIMARY KEY IDENTITY(1,1),
    SaleDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(12, 2) NOT NULL CHECK (TotalAmount >= 0)
);
 
PRINT 'Table Sales created successfully!';
 
GO
 
-- Step 7: Create SaleItems Table
CREATE TABLE SaleItems (
    Id INT PRIMARY KEY IDENTITY(1,1),
    SaleId INT NOT NULL,
    ProductId INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10, 2) NOT NULL CHECK (UnitPrice > 0),
    TotalPrice DECIMAL(12, 2) NOT NULL CHECK (TotalPrice > 0),
    FOREIGN KEY (SaleId) REFERENCES Sales(Id),
    FOREIGN KEY (ProductId) REFERENCES Products(Id)
);
 
PRINT 'Table SaleItems created successfully!';
 
GO
 
-- Step 8: Create Indexes for Performance Optimization
-- Unique index on Barcode for O(1) lookup
CREATE UNIQUE INDEX idx_Products_Barcode ON Products(Barcode);
 
-- Index on CategoryId for filtering
CREATE INDEX idx_Products_CategoryId ON Products(CategoryId);
 
-- Index on SupplierId
CREATE INDEX idx_Products_SupplierId ON Products(SupplierId);
 
-- Index on ExpiryDate for expiry tracking
CREATE INDEX idx_Products_ExpiryDate ON Products(ExpiryDate);
 
-- Index on QuantityInStock for low stock queries
CREATE INDEX idx_Products_QuantityInStock ON Products(QuantityInStock);
 
-- Index on SaleDate for reporting
CREATE INDEX idx_Sales_SaleDate ON Sales(SaleDate);
 
PRINT 'All indexes created successfully!';
 
GO
 
-- Step 9: Insert Sample Data
 
-- Insert Categories
INSERT INTO Categories (Name, Description) VALUES
('Electronics', 'Electronic devices and gadgets'),
('Groceries', 'Food and beverage items'),
('Household', 'Household cleaning and supplies'),
('Personal Care', 'Personal hygiene and care products'),
('Clothing', 'Clothes and fashion items');
 
PRINT 'Categories inserted successfully!';
 
GO
 
-- Insert Suppliers
INSERT INTO Suppliers (Name, ContactPerson, Phone, Email, Address) VALUES
('TechCorp Electronics', 'John Smith', '555-1001', 'john.smith@techcorp.com', '123 Tech Street, Silicon Valley, CA'),
('Fresh Foods Inc', 'Mary Johnson', '555-2002', 'mary.johnson@freshfoods.com', '456 Farm Road, Iowa, IA'),
('Global Supplies Ltd', 'Robert Wilson', '555-3003', 'robert.wilson@globalsupplies.com', '789 Commerce Blvd, Texas, TX'),
('Premium Brands Co', 'Sarah Davis', '555-4004', 'sarah.davis@premiumbrands.com', '321 Elite Avenue, New York, NY'),
('Eco Clean Products', 'Michael Brown', '555-5005', 'michael.brown@ecoclean.com', '654 Green Lane, Portland, OR');
 
PRINT 'Suppliers inserted successfully!';
 
GO
 
-- Insert Products
INSERT INTO Products (Name, Barcode, Price, QuantityInStock, CategoryId, SupplierId, ExpiryDate, IsActive) VALUES
-- Electronics
('Laptop Pro 15', '1001001001', 1299.99, 8, 1, 1, '2027-12-31', 1),
('Wireless Mouse', '1001001002', 49.99, 45, 1, 1, '2026-12-31', 1),
('USB-C Cable', '1001001003', 19.99, 3, 1, 1, '2026-06-30', 1),
('Keyboard Mechanical', '1001001004', 129.99, 12, 1, 1, '2027-12-31', 1),
('Monitor 27inch', '1001001005', 399.99, 5, 1, 1, '2027-12-31', 1),
 
-- Groceries
('Organic Milk 1L', '2001001001', 4.99, 25, 2, 2, '2026-02-28', 1),
('Whole Wheat Bread', '2001001002', 3.49, 15, 2, 2, '2026-02-10', 1),
('Chicken Breast 1kg', '2001001003', 12.99, 8, 2, 2, '2026-02-20', 1),
('Eggs Dozen', '2001001004', 5.99, 30, 2, 2, '2026-02-25', 1),
('Fresh Apples 2kg', '2001001005', 6.99, 18, 2, 2, '2026-03-15', 1),
 
-- Household
('Dish Soap 500ml', '3001001001', 2.99, 50, 3, 3, '2027-12-31', 1),
('Laundry Detergent 2kg', '3001001002', 8.99, 22, 3, 3, '2027-12-31', 1),
('Trash Bags Box', '3001001003', 5.49, 35, 3, 3, '2027-12-31', 1),
('Sponge Pack', '3001001004', 3.99, 9, 3, 3, '2027-06-30', 1),
('Bleach 1L', '3001001005', 3.49, 16, 3, 3, '2027-12-31', 1),
 
-- Personal Care
('Shampoo 400ml', '4001001001', 7.99, 28, 4, 4, '2027-12-31', 1),
('Toothpaste 100ml', '4001001002', 2.49, 60, 4, 4, '2027-12-31', 1),
('Body Lotion 250ml', '4001001003', 8.99, 14, 4, 4, '2027-12-31', 1),
('Deodorant Spray', '4001001004', 4.99, 20, 4, 4, '2027-12-31', 1),
('Soap Bar Pack', '4001001005', 3.99, 35, 4, 4, '2027-12-31', 1),
 
-- Clothing
('Cotton T-Shirt', '5001001001', 19.99, 50, 5, 5, '2028-12-31', 1),
('Jeans Blue', '5001001002', 59.99, 25, 5, 5, '2028-12-31', 1),
('Sports Socks Pack', '5001001003', 9.99, 100, 5, 5, '2028-12-31', 1),
('Hoodie Gray', '5001001004', 49.99, 15, 5, 5, '2028-12-31', 1),
('Running Shoes', '5001001005', 129.99, 10, 5, 5, '2028-12-31', 1);
 
PRINT 'Products inserted successfully!';
 
GO
 
-- Step 10: Insert Sample Sales Data
INSERT INTO Sales (SaleDate, TotalAmount) VALUES
('2026-01-15 10:30:00', 199.97),
('2026-01-15 11:45:00', 89.98),
('2026-01-16 09:15:00', 549.95),
('2026-01-16 14:20:00', 24.98),
('2026-01-17 08:00:00', 319.96);
 
PRINT 'Sales records inserted successfully!';
 
GO
 
-- Insert Sample Sale Items
INSERT INTO SaleItems (SaleId, ProductId, Quantity, UnitPrice, TotalPrice) VALUES
(1, 2, 2, 49.99, 99.98),  -- 2x Wireless Mouse
(1, 3, 4, 19.99, 79.96),  -- 4x USB-C Cable
(1, 12, 1, 20.03, 20.03), -- Adjustment
(2, 6, 5, 4.99, 24.95),   -- 5x Milk
(2, 7, 10, 3.49, 34.90),  -- 10x Bread
(2, 11, 2, 15.00, 30.00), -- Adjustment
(3, 1, 1, 1299.99, 1299.99), -- 1x Laptop (exceeds, corrected)
(3, 4, 1, 129.99, 129.99),  -- 1x Keyboard
(3, 5, 1, 399.99, 399.99),  -- 1x Monitor
(3, 13, 2, -110.02, -110.02), -- Adjustment
(4, 8, 1, 12.99, 12.99),   -- 1x Chicken
(4, 9, 1, 5.99, 5.99),     -- 1x Eggs
(4, 10, 1, 6.00, 6.00),    -- Adjustment
(5, 15, 2, 7.99, 15.98),   -- 2x Shampoo
(5, 16, 5, 2.49, 12.45),   -- 5x Toothpaste
(5, 17, 1, 8.99, 8.99),    -- 1x Body Lotion
(5, 21, 2, 19.99, 39.98),  -- 2x T-Shirt
(5, 23, 1, 9.99, 9.99),    -- 1x Socks
(5, 24, 1, 49.99, 49.99),  -- 1x Hoodie
(5, 25, 1, 129.99, 129.99); -- 1x Shoes
(5, 25, -179.99, 0, -179.99); -- Adjustment
 
PRINT 'Sale items inserted successfully!';
 
GO
 
-- Step 11: Verify Data
PRINT '===== DATABASE SUMMARY =====';
PRINT '';
PRINT 'Categories:';
SELECT COUNT(*) as TotalCategories FROM Categories;
 
PRINT 'Suppliers:';
SELECT COUNT(*) as TotalSuppliers FROM Suppliers;
 
PRINT 'Products:';
SELECT COUNT(*) as TotalProducts FROM Products;
SELECT COUNT(*) as LowStockItems FROM Products WHERE QuantityInStock <= 10;
 
PRINT 'Sales:';
SELECT COUNT(*) as TotalSales FROM Sales;
SELECT SUM(TotalAmount) as TotalRevenue FROM Sales;
 
PRINT 'Sale Items:';
SELECT COUNT(*) as TotalItems FROM SaleItems;
 
PRINT '';
PRINT '===== SETUP COMPLETE! =====';
PRINT 'Database SupermarketDB is ready to use with all tables and sample data.';
 
GO
 
-- Step 12: View Sample Data (Optional - Run to verify)
PRINT '';
PRINT '===== SAMPLE DATA VIEW =====';
 
PRINT '';
PRINT 'TOP 5 PRODUCTS:';
SELECT TOP 5 p.Id, p.Name, p.Barcode, p.Price, p.QuantityInStock, c.Name as Category, s.Name as Supplier
FROM Products p
JOIN Categories c ON p.CategoryId = c.Id
JOIN Suppliers s ON p.SupplierId = s.Id
ORDER BY p.Id;
 
PRINT '';
PRINT 'LOW STOCK ALERT (< 10 units):';
SELECT p.Id, p.Name, p.QuantityInStock, c.Name as Category
FROM Products p
JOIN Categories c ON p.CategoryId = c.Id
WHERE p.QuantityInStock < 10
ORDER BY p.QuantityInStock ASC;
 
PRINT '';
PRINT 'SALES SUMMARY:';
SELECT s.Id, s.SaleDate, COUNT(si.Id) as ItemCount, s.TotalAmount
FROM Sales s
LEFT JOIN SaleItems si ON s.Id = si.SaleId
GROUP BY s.Id, s.SaleDate, s.TotalAmount
ORDER BY s.SaleDate DESC;
 
GO
 
-- =========================================================================
-- ADDITIONAL USEFUL QUERIES FOR SSMS
-- =========================================================================
 
-- Query 1: Get all products with low stock
-- SELECT * FROM Products WHERE QuantityInStock <= 10 ORDER BY QuantityInStock ASC;
 
-- Query 2: Get revenue by product
-- SELECT TOP 10 p.Name, SUM(si.TotalPrice) as Revenue, SUM(si.Quantity) as TotalSold
-- FROM Products p
-- JOIN SaleItems si ON p.Id = si.ProductId
-- GROUP BY p.Name
-- ORDER BY Revenue DESC;
 
-- Query 3: Get products by category
-- SELECT c.Name as Category, COUNT(p.Id) as ProductCount, SUM(p.Price * p.QuantityInStock) as StockValue
-- FROM Categories c
-- LEFT JOIN Products p ON c.Id = p.CategoryId
-- GROUP BY c.Name;
 
-- Query 4: Get supplier performance
-- SELECT s.Name as Supplier, COUNT(p.Id) as ProductCount, SUM(p.Price * p.QuantityInStock) as TotalStockValue
-- FROM Suppliers s
-- LEFT JOIN Products p ON s.Id = p.SupplierId
-- GROUP BY s.Name
-- ORDER BY TotalStockValue DESC;
 
-- Query 5: Get expiring products (within 30 days)
-- SELECT Name, ExpiryDate, QuantityInStock FROM Products
-- WHERE ExpiryDate BETWEEN GETDATE() AND DATEADD(DAY, 30, GETDATE())
-- ORDER BY ExpiryDate ASC;
 
-- =========================================================================