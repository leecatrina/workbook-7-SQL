-- 1. Add a new supplier.
INSERT INTO suppliers (CompanyName, ContactName, ContactTitle, Address, City, Region, PostalCode, Country, Phone)
VALUES ('Company101','CompanyContact','Owner','123 Street','Atlanta','GA','12345','USA','123-456-7890'); 

-- 2. Add a new product provided by that supplier
INSERT INTO products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice)
VALUES ('Product101',30, 1, '10 boxes', 20);

-- 3. List all products and their suppliers.
SELECT products.ProductName, suppliers.CompanyName
FROM products
JOIN suppliers
ON Products.SupplierID = suppliers.SupplierID;

-- 4. Raise the price of your new product by 15%.
UPDATE products
SET UnitPrice = UnitPrice * 1.15
WHERE ProductName = 'Product101';

-- 5. List the products and prices of all products from that supplier.
SELECT products.ProductName, products.UnitPrice
FROM products
JOIN suppliers
ON products.supplierID = suppliers.supplierID
WHERE Suppliers.CompanyName = 'Company101';

-- 6. Delete the new product.
DELETE FROM products
WHERE ProductName = 'Product101';

-- 7. Delete the new supplier.
DELETE FROM suppliers
WHERE CompanyName = 'Company101';

-- 8. List all products.
SELECT *
FROM products;


-- 9. List all suppliers.
SELECT *
FROM suppliers;