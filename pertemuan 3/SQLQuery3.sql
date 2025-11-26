USE RetailStoreDB;

SELECT *
FROM Production.Product;

SELECT Name, ProductNumber, ListPrice
FROM Production.Product

SELECT Name AS [Nama Barang], ListPrice AS 'Harga Jual'
FROM Production.Product;

SELECT Name, ListPrice, (ListPrice * 1.1) AS HargaBaru
FROM Production.Product;

SELECT Name + ' (' + ProductNumber + ')' AS ProdukLengkap
FROM Production.Product;


-- filterisasi --

SELECT Name, Color, ListPrice
FROM Production.Product
WHERE Color = 'black';

SELECT Name, ListPrice
FROM Production.Product
WHERE ListPrice > 1000;


SELECT Name, Color, ListPrice
FROM Production.Product
WHERE Color = 'Black' AND ListPrice > 500;

SELECT Name, Color
FROM Production.Product
WHERE Color IN ('Red', 'Blue', 'Black')
-- Cara lain: WHERE Color = 'Red' OR Color = 'Blue' OR Color = 'Black
ORDER BY Color ASC;

SELECT Name, ProductNumber
FROM Production.Product
WHERE Name LIKE '%Road%';

--BAGIAN 3: AGREGASI & PENGELOMPOKAN (GROUP BY) (Step 3)
--GROUP BY memampatkan banyak baris menjadi satu baris ringkasan berdasarkan
--kolom tertentu.

SELECT COUNT(*) AS TotalProduk
FROM Production.Product;

SELECT Color, COUNT(*) AS JumlahProduk
FROM Production.Product
GROUP BY Color;

SELECT ProductID, SUM(OrderQty) AS TotalTerjual, AVG(UnitPrice) AS
RataRataHarga
FROM Sales.SalesOrderDetail
GROUP BY ProductID;

SELECT Color, Size, COUNT(*) AS Jumlah
FROM Production.Product
GROUP BY Color, Size;


-- BAGIAN 4: FILTER HASIL AGREGASI (HAVING) (Step 4)
 -- HAVING adalah "WHERE" untuk data yang sudah di-group. Ingat diagram: WHERE
-- (Step 2) -> GROUP BY (Step 3) -> HAVING (Step 4) --.


SELECT Color, Size, COUNT(*) AS Jumlah
FROM Production.Product
GROUP BY Color, Size
HAVING COUNT(*) > 1;

SELECT Color, Size, COUNT(*) 
FROM Production.Product
GROUP BY Color, Size;

SELECT Color, COUNT(*) AS JumlahTotal
FROM Production.Product
WHERE ListPrice > 100
GROUP BY Color
HAVING COUNT(*) > 1;

SELECT ProductID, SUM(OrderQty) AS TotalQty
FROM Sales.SalesOrderDetail
GROUP BY ProductID
HAVING SUM(OrderQty) > 10;


SELECT SpecialOfferID, AVG(OrderQty) AS RataRataBeli
FROM Sales.SalesOrderDetail
GROUP BY SpecialOfferID
HAVING AVG(OrderQty) < 20;

SELECT Color
FROM Production.Product
GROUP BY Color
HAVING MAX(ListPrice) > 3000;

SELECT * FROM HumanResources.Employee;

SELECT DISTINCT JobTitle FROM HumanResources.Employee;

SELECT Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;

-- Menghilangkan Duplikasi(DISTINCT)
SELECT DISTINCT JobTitle
FROM HumanResources.Employee;

SELECT Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;

SELECT TOP 5 Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;

SELECT Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC
OFFSET 2 ROWS
FETCH NEXT 5 ROWS ONLY;

SELECT TOP 3 Color, SUM(ListPrice) AS TotalNilaiStok
FROM Production.Product
WHERE ListPrice > 0 -- Step 2: Filter sampah
GROUP BY Color -- Step 3: Kelompokkan
ORDER BY TotalNilaiStok DESC;-- Step 6: Urutkan

SELECT * FROM Sales.SalesOrderDetail;

SELECT TOP 10 ProductID,SUM(LineTotal) AS LineTotal
FROM Sales.SalesOrderDetail
Where OrderQty >= 2
GROUP BY ProductID
HAVING SUM(LineTotal) > 50000
ORDER BY LineTotal DESC;