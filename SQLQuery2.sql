DROP DATABASE IF EXISTS ShopDB
create database ShopDB
go
use ShopDB
go
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS OrderItems;
go
create table Customers(
ID int identity(1,1) not null primary key,
FullName nvarchar(60) not null check( FullName <> ' '),
City nvarchar(50) not null check( City <> ' ')
)
create table Products(
ID int identity(1,1) not null primary key,
Name nvarchar(50) not null check( Name <> ' '),
Price int not null check( Price <> ' ')
)
create table Orders(
ID int identity(1,1) not null primary key,
CustomerId int not null ,
OrderDate date NOT NULL
)
create table OrderItems(
ID int identity(1,1) not null primary key,
OrderId int not null ,
ProductId int not null ,
Quantity int not null check( Quantity <> ' ')
)
SET IDENTITY_INSERT Customers ON;
insert into Customers (ID, FullName, City) values (1, 'Milt Hurndall', 'Sapadun');
insert into Customers (ID, FullName, City) values (2, 'Durand Borth', 'Ostrówek');
insert into Customers (ID, FullName, City) values (3, 'Nonna Nozzolinii', 'Borek Wielkopolski');
insert into Customers (ID, FullName, City) values (4, 'Bernadine Poynser', 'Vargas');
insert into Customers (ID, FullName, City) values (5, 'Vanna Cuncliffe', 'Paris 10');
insert into Customers (ID, FullName, City) values (6, 'Dennie Ledgister', 'Xikou');
insert into Customers (ID, FullName, City) values (7, 'Tull Di Ruggiero', 'Sarishābāri');
insert into Customers (ID, FullName, City) values (8, 'Fletch Rikel', 'Kiyevskoye');
insert into Customers (ID, FullName, City) values (9, 'Inglis Wardlaw', 'Lakkíon');
insert into Customers (ID, FullName, City) values (10, 'Durand Fright', 'Chishmy');
insert into Customers (ID, FullName, City) values (11, 'Nikita Toman', 'Kiyv');
insert into Customers (ID, FullName, City) values (12, 'Sheba Scambler', 'Yonggu');
insert into Customers (ID, FullName, City) values (13, 'Aron Kyles', 'Malhiao');
insert into Customers (ID, FullName, City) values (14, 'Gerhardt Howling', 'Kiyv');
insert into Customers (ID, FullName, City) values (15, 'Humphrey Samsonsen', 'Tanumshede');
insert into Customers (ID, FullName, City) values (16, 'Cletus Walton', 'Kiyv');
insert into Customers (ID, FullName, City) values (17, 'Ede Darnody', 'Kiyv');
insert into Customers (ID, FullName, City) values (18, 'Cassie Madrell', 'Telnice');
insert into Customers (ID, FullName, City) values (19, 'Sheilakathryn Hubbis', 'Kiyv');
insert into Customers (ID, FullName, City) values (20, 'Keenan Vader', 'Hekou');
insert into Customers (ID, FullName, City) values (21, 'Saraann Phelip', 'Fukuyama');
insert into Customers (ID, FullName, City) values (22, 'Ailey Marron', 'Nema');
insert into Customers (ID, FullName, City) values (23, 'Pacorro Sheryne', 'Taimaman');
insert into Customers (ID, FullName, City) values (24, 'Didi Bark', 'Marína');
insert into Customers (ID, FullName, City) values (25, 'Wallace Spackman', 'Polykárpi');
insert into Customers (ID, FullName, City) values (26, 'Jeanna McIlmorie', 'Bell Ville');
insert into Customers (ID, FullName, City) values (27, 'Felicity Gaiford', 'San José de Ocoa');
insert into Customers (ID, FullName, City) values (28, 'Barbette Bizley', 'Falāvarjān');
insert into Customers (ID, FullName, City) values (29, 'Wilbert Doyle', 'Nueva Cajamarca');
insert into Customers (ID, FullName, City) values (30, 'Tyrone Wistance', 'Santiago do Cacém');
SET IDENTITY_INSERT Customers OFF;
SET IDENTITY_INSERT Products ON;
insert into Products (ID, Name, Price) values (1, 'Roasted Sweet Corn', 691);
insert into Products (ID, Name, Price) values (2, 'Pineapple Coconut Rice Mix', 46);
insert into Products (ID, Name, Price) values (3, 'Kale Salad Kit', 664);
insert into Products (ID, Name, Price) values (4, 'Personal Blender with Cups', 59);
insert into Products (ID, Name, Price) values (5, 'Outdoor Picnic Blanket', 578);
insert into Products (ID, Name, Price) values (6, 'Maple Glazed Carrots', 196);
insert into Products (ID, Name, Price) values (7, 'Vegan Tacos', 442);
insert into Products (ID, Name, Price) values (8, 'Fitness Foam Roller', 158);
insert into Products (ID, Name, Price) values (9, 'Mechanical Pencil Set', 935);
insert into Products (ID, Name, Price) values (10, 'Organic Cereal Bars', 100);
insert into Products (ID, Name, Price) values (11, 'Plant-Based Protein Bars', 319);
insert into Products (ID, Name, Price) values (12, 'Portable Solar Camp Shower', 108);
insert into Products (ID, Name, Price) values (13, 'Heavy-Duty Utility Tote', 687);
insert into Products (ID, Name, Price) values (14, 'Silicone Baking Cups', 720);
insert into Products (ID, Name, Price) values (15, 'Savory Pumpkin Soup', 915);
insert into Products (ID, Name, Price) values (16, 'Almond Flour', 303);
insert into Products (ID, Name, Price) values (17, 'Portable Phone Charger', 955);
insert into Products (ID, Name, Price) values (18, 'Dog Training Whistle', 107);
insert into Products (ID, Name, Price) values (19, 'Ginger Turmeric Shots', 997);
insert into Products (ID, Name, Price) values (20, 'Desk Lamp with USB Port', 257);
insert into Products (ID, Name, Price) values (21, 'Sports Windbreaker', 938);
insert into Products (ID, Name, Price) values (22, 'Vegetable Stir Fry Mix', 657);
insert into Products (ID, Name, Price) values (23, 'Smart Thermostat with Wi-Fi', 200);
insert into Products (ID, Name, Price) values (24, 'Ramen Noodle Soup Cups', 203);
insert into Products (ID, Name, Price) values (25, 'Garlic Herb Cream Cheese', 341);
insert into Products (ID, Name, Price) values (26, 'Organic Granola', 837);
insert into Products (ID, Name, Price) values (27, 'Basil-infused Olive Oil', 693);
insert into Products (ID, Name, Price) values (28, 'Almond Flour Tortillas', 548);
insert into Products (ID, Name, Price) values (29, 'Multi-Function Meat Tenderizer', 748);
insert into Products (ID, Name, Price) values (30, 'Savory Oats', 756);
SET IDENTITY_INSERT Products OFF;
SET IDENTITY_INSERT Orders ON;
insert into Orders (ID, CustomerId, OrderDate) values (1, 1, '2025-05-11');
insert into Orders (ID, CustomerId, OrderDate) values (2, 2, '2025-04-16');
insert into Orders (ID, CustomerId, OrderDate) values (3, 3, '2025-03-31');
insert into Orders (ID, CustomerId, OrderDate) values (4, 4, '2025-02-11');
insert into Orders (ID, CustomerId, OrderDate) values (5, 5, '2025-08-09');
insert into Orders (ID, CustomerId, OrderDate) values (6, 6, '2025-02-11');
insert into Orders (ID, CustomerId, OrderDate) values (7, 7, '2025-08-05');
insert into Orders (ID, CustomerId, OrderDate) values (8, 8, '2025-10-23');
insert into Orders (ID, CustomerId, OrderDate) values (9, 9, '2025-10-04');
insert into Orders (ID, CustomerId, OrderDate) values (10, 10, '2025-09-16');
insert into Orders (ID, CustomerId, OrderDate) values (11, 11, '2025-02-21');
insert into Orders (ID, CustomerId, OrderDate) values (12, 12, '2025-03-10');
insert into Orders (ID, CustomerId, OrderDate) values (13, 13, '2025-01-28');
insert into Orders (ID, CustomerId, OrderDate) values (14, 14, '2025-05-20');
insert into Orders (ID, CustomerId, OrderDate) values (15, 15, '2025-06-25');
insert into Orders (ID, CustomerId, OrderDate) values (16, 16, '2025-03-16');
insert into Orders (ID, CustomerId, OrderDate) values (17, 17, '2025-02-16');
insert into Orders (ID, CustomerId, OrderDate) values (18, 18, '2025-05-09');
insert into Orders (ID, CustomerId, OrderDate) values (19, 19, '2025-08-18');
insert into Orders (ID, CustomerId, OrderDate) values (20, 20, '2025-02-11');
insert into Orders (ID, CustomerId, OrderDate) values (21, 21, '2025-04-12');
insert into Orders (ID, CustomerId, OrderDate) values (22, 22, '2025-07-22');
insert into Orders (ID, CustomerId, OrderDate) values (23, 23, '2025-05-07');
insert into Orders (ID, CustomerId, OrderDate) values (24, 24, '2025-04-14');
insert into Orders (ID, CustomerId, OrderDate) values (25, 25, '2025-08-19');
insert into Orders (ID, CustomerId, OrderDate) values (26, 26, '2025-03-18');
insert into Orders (ID, CustomerId, OrderDate) values (27, 27, '2025-06-08');
insert into Orders (ID, CustomerId, OrderDate) values (28, 28, '2025-09-16');
insert into Orders (ID, CustomerId, OrderDate) values (29, 29, '2025-03-12');
insert into Orders (ID, CustomerId, OrderDate) values (30, 30, '2025-05-04');
SET IDENTITY_INSERT Orders OFF;
SET IDENTITY_INSERT OrderItems ON;
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (1, 1, 1, 4);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (2, 2, 2, 5);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (3, 3, 3, 5);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (4, 4, 4, 5);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (5, 5, 5, 4);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (6, 6, 6, 5);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (7, 7, 7, 5);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (8, 8, 8, 5);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (9, 9, 9, 4);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (10, 10, 10, 1);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (11, 11, 11, 2);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (12, 12, 12, 5);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (13, 13, 13, 4);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (14, 14, 14, 5);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (15, 15, 15, 2);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (16, 16, 16, 2);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (17, 17, 17, 2);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (18, 18, 18, 1);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (19, 19, 19, 4);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (20, 20, 20, 3);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (21, 21, 21, 4);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (22, 22, 22, 4);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (23, 23, 23, 4);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (24, 24, 24, 4);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (25, 25, 25, 4);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (26, 26, 26, 2);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (27, 27, 27, 2);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (28, 28, 28, 2);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (29, 29, 29, 4);
insert into OrderItems (ID, OrderId, ProductId, Quantity) values (30, 30, 30, 3);
SET IDENTITY_INSERT OrderItems OFF;

--1
SELECT C.FullName as CustName, OI.Quantity as OrdCount
FROM Customers AS C
JOIN Orders AS O
    ON C.ID = O.CustomerId
JOIN OrderItems AS OI
    ON O.ID = OI.OrderId


--2
SELECT DISTINCT P.Name
FROM Products AS P
JOIN OrderItems AS OI
    ON P.ID = OI.ProductId;
--3
SELECT P.Name
FROM Products AS P
JOIN OrderItems AS OI
    ON P.ID = OI.ProductId
WHERE OI.ID IS NULL;
--4
SELECT P.Name, OI.Quantity AS OrdersCount
FROM Customers AS C
JOIN Orders AS O
    ON C.ID = O.CustomerId
JOIN OrderItems AS OI
    ON O.ID = OI.OrderId
JOIN Products AS P
    ON P.ID = OI.ProductId
where OI.Quantity >= 1;
--5
SELECT P.Name, OI.Quantity AS OrdersCount
FROM Customers AS C
JOIN Orders AS O
    ON C.ID = O.CustomerId
JOIN OrderItems AS OI
    ON O.ID = OI.OrderId
JOIN Products AS P
    ON P.ID = OI.ProductId
where OI.Quantity < 1;
--6
SELECT C.FullName
FROM Customers AS C
JOIN Orders AS O
    ON C.ID = O.CustomerId
JOIN OrderItems AS OI
    ON O.ID = OI.OrderId
JOIN Products AS P
    ON P.ID = OI.ProductId
WHERE C.City = 'Kiyv' and OI.Quantity > 1;
--7
SELECT C.FullName, SUM(P.Price * OI.Quantity) AS TotalAmount
FROM Customers AS C
JOIN Orders AS O
    ON C.ID = O.CustomerId
JOIN OrderItems AS OI
    ON O.ID = OI.OrderId
JOIN Products AS P
    ON P.ID = OI.ProductId
GROUP BY C.FullName;
--8
SELECT C.FullName, AVG(OI.Quantity) AS AvgQuantityPerOrder
FROM Customers AS C
JOIN Orders AS O
    ON C.ID = O.CustomerId
JOIN OrderItems AS OI
    ON O.ID = OI.OrderId
GROUP BY C.FullName;
--9
UPDATE Products
SET Price = Price * 1.1
WHERE Price > 500;
--10
DELETE FROM Products
WHERE Price < 50;
--11
INSERT INTO Customers (FullName, City)
VALUES ('ivan', 'Lviv');
--12
SELECT P.Name, SUM(OI.Quantity) AS TotalSold
FROM Products AS P
JOIN OrderItems AS OI
    ON P.ID = OI.ProductId
GROUP BY P.Name