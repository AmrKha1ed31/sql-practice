CREATE TABLE Customers (
Id INT IDENTITY PRIMARY KEY,
Name NVARCHAR(50),
City NVARCHAR(50));

CREATE TABLE Orders (
Id INT IDENTITY PRIMARY KEY,
CustomerId INT FOREIGN KEY REFERENCES Customers(Id),
Total DECIMAL(10,2),
OrderDate DATE);

INSERT INTO Customers (Name, City) VALUES 
('Amr','Cairo'),
('mahmoud','Alexandria'),
('ahmed','Asyut'),
('ali','Giza'),
('mohamed','Cairo'),
('Hana','Tanta');

INSERT INTO Orders (CustomerId, Total, OrderDate) VALUES
(1,100.50,'2023-01-15'),
(2,200.75,'2023-02-20'),
(3,150.00,'2023-03-10'),
(4,300.25,'2023-04-05'),
(5,250.00,'2023-05-12'),
(4,175.50,'2023-06-18'),
(1,400.00,'2023-07-22'),
(3,350.75,'2023-08-30'),
(5,500.00,'2023-09-15'),
(2,600.25,'2023-10-10');

