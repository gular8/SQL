CREATE DATABASE Shop
-- musteqil tablelar
CREATE TABLE Categoriess (
    [Id] INT PRIMARY KEY IDENTITY(1,1),
    [Name] NVARCHAR(100) NOT NULL
);

CREATE TABLE Customerss (
    [Id] INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Phone NVARCHAR(20),
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- MƏRHƏLƏ 2: 1-ci səviyyəli asılı (Child) cədvəllər
CREATE TABLE Products (
    [Id] INT PRIMARY KEY IDENTITY(1,1),
    [Name] NVARCHAR(150) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    StockCount INT NOT NULL,
    CategoryId INT NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryId) REFERENCES Categoriess(id)
);

CREATE TABLE Orders (
    [Id] INT PRIMARY KEY IDENTITY(1,1),
    CustomerId INT NOT NULL,
    OrderDate DATETIME DEFAULT GETDATE(),
    Status NVARCHAR(50) NOT NULL,
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerId) REFERENCES Customerss(id)
);

-- MƏRHƏLƏ 3: 2-ci səviyyəli asılı (Child) cədvəllər
CREATE TABLE OrderItems (
    [Id] INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT NOT NULL,
    ProductId INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10, 2) NOT NULL,
    CONSTRAINT FK_OrderItems_Orders FOREIGN KEY (OrderId) REFERENCES Orders(id),
    CONSTRAINT FK_OrderItems_Products FOREIGN KEY (ProductId) REFERENCES Products(id)
);

CREATE TABLE Payments (
    [Id] INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL,
    PaymentDate DATETIME DEFAULT GETDATE(),
    PaymentMethod NVARCHAR(50) NOT NULL,
    PaymentStatus NVARCHAR(50) NOT NULL,
    CONSTRAINT FK_Payments_Orders FOREIGN KEY (OrderId) REFERENCES Orders(id)
);


INSERT INTO Categoriess (name) VALUES
('Smartfonlar və Aksesuarlar'),
('Noutbuklar və Kompüterlər'),
('Məişət Texnikası'),
('Geyim və Ayaqqabı'),
('Kitab və Dəftərxana');


INSERT INTO Products (name, price, StockCount, CategoryId, CreatedAt) VALUES
('iPhone 15 Pro 256GB', 2699.99, 15, 1, '2026-01-10 10:00:00'),
('Samsung Galaxy S24 Ultra', 2499.00, 20, 1, '2026-01-11 11:30:00'),
('AirPods Pro 2', 549.50, 40, 1, '2026-01-12 09:15:00'),
('MacBook Air M3 13-inch', 2899.00, 10, 2, '2026-01-15 14:20:00'),
('ASUS ROG Strix G16', 3450.00, 8, 2, '2026-01-16 16:45:00'),
('Logitech MX Master 3S Mouse', 220.00, 35, 2, '2026-01-18 12:00:00'),
('Philips Hava Fritözü (Airfryer)', 389.90, 25, 3, '2026-01-20 10:10:00'),
('Dyson V15 Detect Tozsoran', 1650.00, 12, 3, '2026-01-22 15:00:00'),
('DeLonghi Qəhvə Maşını', 890.00, 14, 3, '2026-01-25 13:30:00'),
('Nike Air Force 1 Krossovka', 260.00, 50, 4, '2026-02-01 11:00:00'),
('Zara Kişi Kətan Köynək', 89.90, 60, 4, '2026-02-02 14:15:00'),
('Mango Qadın Trençkot', 199.00, 30, 4, '2026-02-04 17:20:00'),
('Clean Code - Robert C. Martin', 65.00, 45, 5, '2026-02-05 09:40:00'),
('Atomik Vərdişlər - James Clear', 24.50, 80, 5, '2026-02-06 10:50:00'),
('Moleskine Klassik Qeyd Dəftəri', 38.00, 100, 5, '2026-02-08 16:00:00');

-- 3. Ən azı 5 müştəri (6 ədəd, fərqli email domain-ləri ilə)
INSERT INTO Customerss (FirstName, LastName, Email, Phone, CreatedAt) VALUES
('Elvin', 'Məmmədov', 'elvin.mammadov@gmail.com', '+994501234567', '2026-02-10 09:00:00'),
('Aysel', 'Əliyeva', 'aysel.aliyeva@code.edu.az', '+994552345678', '2026-02-11 10:30:00'),
('Murad', 'Həsənov', 'murad.hasanov@mail.ru', '+994703456789', '2026-02-12 12:15:00'),
('Nigar', 'Quliyeva', 'nigar.guliyeva@outlook.com', '+994514567890', '2026-02-14 14:45:00'),
('Tural', 'Rəhimov', 'tural.rahimov@yahoo.com', '+994775678901', '2026-02-15 16:20:00'),
('Səbinə', 'Kərimova', 'sabina.karimova@code.edu.az', '+994506789012', '2026-02-16 18:00:00');


INSERT INTO Orders (CustomerId, OrderDate, Status) VALUES
(1, '2026-03-01 11:20:00', 'Completed'),
(2, '2026-03-02 14:10:00', 'Completed'),
(3, '2026-03-03 16:45:00', 'Shipped'),
(4, '2026-03-04 09:30:00', 'Completed'),
(5, '2026-03-05 18:15:00', 'Processing'),
(6, '2026-03-06 12:00:00', 'Completed'),
(1, '2026-03-07 15:40:00', 'Pending'),
(2, '2026-03-08 19:05:00', 'Completed');


INSERT INTO OrderItems (OrderId, ProductId, Quantity, UnitPrice) VALUES
(1, 1, 1, 2699.99),
(1, 3, 1, 549.50),
(2, 4, 1, 2899.00),
(2, 6, 1, 220.00),
(3, 7, 1, 389.90),
(3, 14, 2, 24.50),
(4, 10, 1, 260.00),
(4, 12, 1, 199.00),
(5, 5, 1, 3450.00),
(5, 13, 1, 65.00),
(6, 8, 1, 1650.00),
(6, 9, 1, 890.00),
(7, 11, 2, 89.90),
(7, 15, 1, 38.00),
(8, 2, 1, 2499.00),
(8, 13, 1, 65.00);


INSERT INTO Payments (OrderId, Amount, PaymentDate, PaymentMethod, PaymentStatus) VALUES
(1, 3249.49, '2026-03-01 11:25:00', 'Credit Card', 'Paid'),
(2, 3119.00, '2026-03-02 14:12:00', 'Apple Pay', 'Paid'),
(3, 438.90,  '2026-03-03 16:50:00', 'Debit Card', 'Paid'),
(4, 459.00,  '2026-03-04 09:35:00', 'Credit Card', 'Paid'),
(6, 2540.00, '2026-03-06 12:05:00', 'Bank Transfer', 'Paid'),
(8, 2564.00, '2026-03-08 19:10:00', 'Google Pay', 'Paid');

