# Supermarket Management System - Console Application

## Overview
A comprehensive C# .NET console application for managing small supermarket operations with inventory tracking, sales management, and reporting capabilities.

##  Key Features

### Product Management
- Add/Update/Delete products
- Search by product name (Binary Search Tree - O(log n))
- Search by barcode (Hash Index - O(1))
- View all products with formatted display
- Expiry date tracking
- Supplier and category management

###  Sales Management
- Record transactions with multiple items
- Automatic stock updates
- Sales history tracking
- Transaction total calculation

###  Reporting
- **Low Stock Alerts**: Products below threshold
- **Sales by Product**: Revenue and quantity metrics
- **Category Reports**: Inventory value by category

###  Data Validation
- Unique product barcodes
- Positive pricing validation
- Valid stock quantities
- Future expiry dates
- Required supplier details

##  Technical Architecture

### Data Structures
1. **Binary Search Tree (ProductBST)**
   - Efficient name-based product search
   - Time Complexity: O(log n) average case
   - Supports partial name matching

2. **Hash Index (ProductHashIndex)**
   - Barcode-based instant lookup
   - Time Complexity: O(1) average case
   - Dictionary-based implementation

3. **Category Index (CategoryIndex)**
   - Fast category filtering
   - Time Complexity: O(1) + O(k) where k = products in category

### Database
- **Engine**: SQL Server with Entity Framework Core
- **Tables**: Products, Categories, Suppliers, Sales, SaleItems
- **Indexes**: Unique on Barcode, Foreign Key optimizations
- **Relationships**: One-to-Many (Category→Products, Supplier→Products)

##  Project Structure

```
SupermarketManagementSystem/
├── Program.cs                      # Entry point
├── Models.cs                       # Entity models
├── SupermarketDbContext.cs         # EF Core context
├── DataStructures.cs               # Custom data structures (BST, HashIndex)
├── Services.cs                     # Business logic layer
├── ConsoleMenu.cs                  # UI/Console interface
├── UnitTests.cs                    # XUnit test cases
├── SupermarketManagementSystem.csproj  # Project file
├── appsettings.json                # Configuration
├── SETUP_GUIDE.md                  # Installation instructions
├── TIME_COMPLEXITY_ANALYSIS.md     # Performance analysis
└── README.md                       # This file
```

##  Quick Start

### Prerequisites
```bash
- .NET 8.0 SDK
- SQL Server 2019+
- Visual Studio 2022 or VS Code
```

### Installation
```bash
# 1. Create project
dotnet new console -n SupermarketManagementSystem
cd SupermarketManagementSystem

# 2. Copy all provided files to project directory

# 3. Install dependencies
dotnet add package Microsoft.EntityFrameworkCore
dotnet add package Microsoft.EntityFrameworkCore.SqlServer
dotnet add package Xunit

# 4. Update connection string in Program.cs
# Edit: "Server=YOUR_SERVER;Database=SupermarketDB;..."

# 5. Run application
dotnet run
```

### First Time Setup
```bash
# Database auto-creates on first run
# Then add initial data:
INSERT INTO Categories VALUES (1, 'Electronics', 'Electronic devices');
INSERT INTO Suppliers VALUES (1, 'TechCorp', 'John Smith', '555-1234', 'john@tech.com', '123 St');
```

##  Usage Examples

### Add Product
```
Menu → Product Management → Add Product
Name: Laptop
Barcode: 123456789
Price: 999.99
Quantity: 10
Category ID: 1
Supplier ID: 1
Expiry Date: 2026-12-31
```

### Search Product
```
Menu → Product Management → Search by Name
Enter: "Laptop"
Result: Shows matching products with details
```

### Record Sale
```
Menu → Sales Management → Record Sale
Product ID: 1, Quantity: 2
Product ID: 2, Quantity: 1
(Stock automatically updated)
```

### View Reports
```
Menu → Reports
- Low Stock Alert (< 10 units)
- Sales by Product (revenue metrics)
- Category Report (inventory value)
```

##  Performance Analysis

| Operation | Complexity | Use Case |
|-----------|-----------|----------|
| Search by Barcode | O(1) | Point-of-sale lookups |
| Search by Name | O(log n) | Product discovery |
| Add Product | O(1) | Bulk imports |
| Record Sale | O(m) | Transactions |
| Generate Reports | O(n log n) | Analytics |
| Low Stock Filter | O(n) | Inventory alerts |

##  Unit Tests

Run all tests:
```bash
dotnet test
```

Test Coverage:
-  AddProduct with valid data
-  AddProduct with invalid price/quantity
-  SearchByBarcode (existing/non-existing)
-  SearchByName (partial matching)
-  GetLowStockProducts
-  Binary Search Tree insertion
-  Hash Index operations

##  Key Classes & Methods

### ProductService
```csharp
public void AddProduct(Product product)
public void UpdateProduct(int id, Product product)
public void DeleteProduct(int id)
public List<Product> SearchByName(string name)        // BST - O(log n)
public Product SearchByBarcode(string barcode)        // Hash - O(1)
public List<Product> GetLowStockProducts(int threshold)
public List<Product> GetAllProducts()
```

### SaleService
```csharp
public void RecordSale(List<(int productId, int quantity)> items)
public List<Sale> GetAllSales()
```

### ReportService
```csharp
public void GenerateLowStockReport()
public void GenerateSalesByProductReport()
public void GenerateCategoryReport()
```

##  Database Schema

### Products
```sql
CREATE TABLE Products (
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(255) NOT NULL,
    Barcode NVARCHAR(50) UNIQUE NOT NULL,
    Price DECIMAL(10,2),
    QuantityInStock INT,
    CategoryId INT FOREIGN KEY,
    SupplierId INT FOREIGN KEY,
    ExpiryDate DATETIME,
    CreatedDate DATETIME,
    IsActive BIT
);
```

### Sales
```sql
CREATE TABLE Sales (
    Id INT PRIMARY KEY IDENTITY,
    SaleDate DATETIME,
    TotalAmount DECIMAL(12,2)
);

CREATE TABLE SaleItems (
    Id INT PRIMARY KEY IDENTITY,
    SaleId INT FOREIGN KEY,
    ProductId INT FOREIGN KEY,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    TotalPrice DECIMAL(12,2)
);
```

##  Validation Rules

| Field | Rules |
|-------|-------|
| Product Name | Required, max 255 chars |
| Barcode | Required, unique, max 50 chars |
| Price | Must be > 0 |
| Quantity | Must be ≥ 0 |
| Expiry Date | Must be future date |
| Category | Must exist in Categories table |
| Supplier | Must exist in Suppliers table |

##  Configuration

Edit `appsettings.json`:
```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost;Database=SupermarketDB;..."
  },
  "Settings": {
    "LowStockThreshold": 10,
    "MaxProductNameLength": 255,
    "CurrencyFormat": "USD"
  }
}
```

##  Scalability & Future Enhancements

### Current Capacity
-  Up to 100,000 products
-  Supports multiple categories & suppliers
-  Single-location tracking
-  Console-based interface

### Planned Enhancements
-  WPF/WinForms GUI
-  REST API (ASP.NET Core)
-  Email notifications for low stock
-  Advanced reporting (charts/graphs)
-  User authentication & roles
-  Barcode scanner integration
-  Multi-location support
-  Cloud database migration

##  Troubleshooting

**Database Connection Error**
```
 Verify SQL Server is running
 Check connection string in Program.cs
 Use: Server=localhost;Database=SupermarketDB;Trusted_Connection=true;
```

**Duplicate Barcode Error**
```
 Each product must have unique barcode
Check existing products before adding
```

**Expiry Date Validation**
```
→ Date must be in future
→ Format: YYYY-MM-DD
→ Example: 2026-12-31
```

##  Documentation Files

1. **SETUP_GUIDE.md** - Detailed installation instructions
2. **TIME_COMPLEXITY_ANALYSIS.md** - Performance characteristics
3. **README.md** - This file (overview & features)

##  Use Cases

### Small Supermarket (100-200 products)
- Daily inventory tracking
- Sales records
- Low stock alerts
- Category reports

### General Retail Store
- Multiple suppliers
- Price management
- Expiry date monitoring
- Revenue analytics

## License & Support

This system is designed for educational and small business use. 
For enterprise deployment, consider migration to cloud-based solutions.

## Learning Outcomes

This project demonstrates:
-  Custom data structure implementation (BST, Hash tables)
-  Entity Framework Core with SQL Server
-  Service-oriented architecture
-  Unit testing with XUnit
-  Time complexity analysis
-  Database design & normalization
-  CRUD operations
-  Input validation & error handling

---

**Last Updated**: 2026
**Version**: 1.0
**Framework**: .NET 8.0
**Database**: SQL Server 2019+
