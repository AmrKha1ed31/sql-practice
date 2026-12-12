--1) اسم العميل وقيمة الأوردر، للأوردرات الأكبر من 300 بس.
SELECT c.Name, o.Total
FROM Customers c
INNER JOIN Orders o ON c.Id = o.CustomerId
WHERE o.Total > 300;

--2) كل الأوردرات مع اسم العميل، مرتبة بالتاريخ من الأقدم للأحدث
SELECT o.Id AS OrderId, c.Name , o.Total, o.OrderDate
FROM Orders o
INNER JOIN Customers c ON o.CustomerId = c.Id
ORDER BY o.OrderDate ASC;

--3) العملاء اللي معملوش ولا أوردر خالص 
SELECT c.Id, c.Name,c.City
FROM Customers c
LEFT JOIN Orders o ON c.Id = o.CustomerId 
WHERE o.Id IS NULL;

--4) إجمالي مشتريات كل عميل 
SELECT c.Name, SUM(o.Total) AS TotalPurchases
FROM Customers c
LEFT JOIN Orders o ON c.Id = o.CustomerId
GROUP BY c.Id, c.Name; 



