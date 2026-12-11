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
