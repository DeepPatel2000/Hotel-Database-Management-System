-- Sample portfolio-ready SQL queries based on the original project

-- 1) Number of departments in hotel operations
SELECT COUNT(Department_ID) AS num_of_departments
FROM Department;

-- 2) Services offered across hotels
SELECT Service_Name AS Services_Offered
FROM Hotel_Service;

-- 3) Hotels that offer shopping
SELECT Hotel_Name, Supplier_ProductType AS Has_Shopping
FROM Suppliers
INNER JOIN Hotel ON Suppliers.Hotel_ID = Hotel.Hotel_ID
GROUP BY Hotel_Name, Supplier_ProductType
HAVING Supplier_ProductType = 'Shopping';

-- 4) Hotels that offer breakfast + restaurant + drinks
SELECT Hotel_Name, Service_Name AS Services_Offered
FROM Hotel_Service
INNER JOIN Hotel ON Hotel_Service.Hotel_ID = Hotel.Hotel_ID
GROUP BY Hotel_Name, Service_Name
HAVING Service_Name = 'Breakfast + Restaurant + Drinks';

-- 5) Employees associated with bookings
SELECT e.Employee_ID,
       e.Employee_FName,
       e.Employee_LName,
       c.Customer_ID,
       c.Customer_LName,
       b.Booking_Date
FROM Employee AS e, Booking AS b, Customer AS c
WHERE e.Employee_ID = b.Employee_ID
  AND c.Customer_ID = b.Customer_ID
ORDER BY Employee_FName;

-- 6) Customers with above-average payment totals
SELECT Customer_FNAME,
       Customer_LName,
       Payment_Total
FROM Customer
INNER JOIN Payment ON Customer.Customer_ID = Payment.Customer_ID
WHERE Payment_Total > (
    SELECT AVG(Payment_Total)
    FROM Payment, Customer
    WHERE Payment.Customer_ID = Customer.Customer_ID
);

-- 7) Employees in the service department
SELECT *
FROM Employee
WHERE Department_ID = (
    SELECT Department_ID
    FROM Department
    WHERE Department_Name LIKE 'Service'
);

-- 8) Number of bookings for Hotel 1
SELECT COUNT(*) AS [Number of Booking For Hotel 1]
FROM Customer
WHERE Hotel_ID = 1;

-- 9) Total revenue for year 2022
SELECT SUM(Payment_total) AS [Revenue for Year 2022]
FROM Payment
WHERE YEAR(Payment_Date) = 2022;
