-- 1) كل العملاء اللي في القاهرة
SELECT * FROM Customers WHERE City = 'Cairo';

-- 2) الأوردرات الأكبر من 500، مرتبة من الأكبر للأصغر
SELECT * FROM Orders WHERE Total > 500 ORDER BY Total DESC;

-- 3) أعلى 3 أوردرات
SELECT TOP 3 * FROM Orders ORDER BY Total DESC;

-- 4) عدد العملاء الكلي
SELECT COUNT(*) AS NumberOfCustomers FROM Customers;

-- 5) متوسط قيمة الأوردرات
SELECT AVG(Total) AS AverageOrderTotal FROM Orders;

-- 6) العملاء اللي اسمهم فيه حرف a
SELECT * FROM Customers WHERE Name LIKE '%a%';

-- 7) اعلى عملاء بمجموع مشتريتهم 
SELECT TOP 3 Customers.Id, Customers.Name, SUM(Orders.Total) AS TotalSpent
FROM Customers c
JOIN Orders  o ON o.CustomerId = c.Id
GROUP BY Customers.Id, Customers.Name
ORDER BY TotalSpent DESC;

--8)عملاء من غير اي طلب 
SELECT Customers.Id, Customers.Name
FROM Customers
LEFT JOIN Orders O ON O.CustomerId = Customers.Id
WHERE O.OrderId is null;

--9) متوسط قيمة الطلب لكل عميل 
SELECT Customers.Id, Customers.Name, AVG(Orders.Total) AS AVGOrderValue
FROM Customers c
join Orders o ON o.CustomerId = c.Id
group by Customers.Id, Customers.Name
order by AVGOrderValue DESC;

--10) عدد الطلبات في كل شهر 
select year(OrderDate) as OrderYear, month(OrderDate) as OrderMonth, sum(Total) as TotalSales
from Orders
group by year(OrderDate), month(OrderDate)
order by OrderYear, OrderMonth;
