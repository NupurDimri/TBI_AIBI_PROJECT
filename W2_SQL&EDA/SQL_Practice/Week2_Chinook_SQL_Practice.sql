--------------QUERY 1--------------
-- 1. BASIC SELECT + WHERE
-- Find customers located in Brazil.
SELECT CustomerId,FirstName, LastName, Country
FROM Customer WHERE Country = 'Brazil';


----------QUERY 2---------------
-- 2. BASIC SELECT + WHERE
-- Find tracks whose unit price is greater than 1.00.
SELECT TrackId,Name,UnitPrice
FROM Track WHERE UnitPrice > 1.00;



--------------QUERY 3--------------
-- 3. ORDER BY
-- Show the 10 most expensive tracks, from highest to lowest price.
SELECT TrackId,Name,UnitPrice
FROM Track ORDER BY UnitPrice DESC LIMIT 10;


--------------QUERY 4--------------
-- 4. GROUP BY + AGGREGATE (COUNT)
-- Count how many invoices each customer has.

SELECT CustomerId,COUNT(InvoiceId) AS invoice_count
FROM Invoice GROUP BY CustomerId ORDER BY invoice_count DESC;



--------------QUERY 5--------------
-- 5. GROUP BY + AGGREGATE (SUM and AVG)
-- Summarize total and average invoice value for each country.
SELECT BillingCountry,SUM(Total) AS total_revenue,AVG(Total) AS average_invoice_value
FROM Invoice GROUP BY BillingCountry ORDER BY total_revenue DESC;



--------------QUERY 6--------------
-- 6. HAVING
-- Show customers whose total invoice spending is greater than $40.
-- HAVING filters groups after the SUM has been calculated.
SELECT CustomerId,SUM(Total) AS total_spending
FROM Invoice GROUP BY CustomerId
HAVING SUM(Total) > 40 ORDER BY total_spending DESC;

-----------QUERY 7-------------------
-- 7. INNER JOIN
-- Combine customers with their invoices.
-- Only customers who have at least one invoice are returned.

SELECT c.CustomerId, c.FirstName,c.LastName,i.InvoiceId,i.InvoiceDate,i.Total
FROM Customer AS c INNER JOIN Invoice AS i ON c.CustomerId = i.CustomerId
ORDER BY c.CustomerId, i.InvoiceDate;




--------------QUERY 8--------------
-- 8. INNER JOIN
-- Combine tracks with their genre names.
-- Only tracks with a matching genre are returned.
SELECT t.TrackId, t.Name AS track_name, g.Name AS genre_name
FROM Track AS t INNER JOIN Genre AS g ON t.GenreId = g.GenreId
ORDER BY genre_name, track_name LIMIT 30;





--------------QUERY 9--------------
-- 9. LEFT JOIN
-- List every customer and any invoices they may have.
-- All customers are preserved, including customers with no invoices.

SELECT c.CustomerId,c.FirstName,c.LastName,i.InvoiceId,i.Total
FROM Customer AS c LEFT JOIN Invoice AS i ON c.CustomerId = i.CustomerId
ORDER BY c.CustomerId;




--------------QUERY 10--------------
-- 10. SUBQUERY
-- Find tracks whose duration is greater than the average track duration.
-- The inner query calculates the average; the outer query finds longer tracks.

SELECT TrackId,Name, Milliseconds FROM Track WHERE Milliseconds > (
SELECT AVG(Milliseconds) FROM Track)ORDER BY Milliseconds DESC LIMIT 20;






