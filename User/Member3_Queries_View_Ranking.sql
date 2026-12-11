USE VehicleRentalDB;
GO

-- 1) استعلام المركبات التي لم تُحجز أبدًا (LEFT JOIN مع IS NULL)
SELECT 
    v.Vehicle_ID,
    v.Owner_ID,
    v.Brand,
    v.Model,
    v.Color,
    v.Price_Per_Day,
    v.Availability
FROM Vehicle v
LEFT JOIN BOOKING b 
    ON v.Vehicle_ID = b.vehicle_id
WHERE b.Booking_ID IS NULL;
GO

-- 2) إنشاء View لملخص الحجوزات (دمج بيانات الحجز مع العميل والمركبة)
CREATE OR ALTER VIEW vw_Booking_Summary
AS
SELECT 
    b.Booking_ID,
    b.user_id,
    u.First_Name + ' ' + u.Last_Name AS Customer_Name,
    u.Email,
    b.vehicle_id,
    v.Brand,
    v.Model,
    b.start_datetime,
    b.end_datetime,
    b.booking_status,
    b.total_cost
FROM BOOKING b
INNER JOIN [User] u 
    ON b.user_id = u.User_ID
INNER JOIN Vehicle v 
    ON b.vehicle_id = v.Vehicle_ID;
GO

-- عرض البيانات من الـ View للتأكد
SELECT * FROM vw_Booking_Summary;
GO

-- 3) ترتيب حجوزات كل عميل باستخدام ROW_NUMBER مع PARTITION BY User_ID
SELECT 
    b.user_id,
    u.First_Name + ' ' + u.Last_Name AS Customer_Name,
    b.Booking_ID,
    b.vehicle_id,
    v.Brand,
    v.Model,
    b.start_datetime,
    b.end_datetime,
    b.booking_status,
    b.total_cost,
    ROW_NUMBER() OVER (
        PARTITION BY b.user_id 
        ORDER BY b.start_datetime ASC, b.Booking_ID ASC
    ) AS Booking_Rank
FROM BOOKING b
INNER JOIN [User] u 
    ON b.user_id = u.User_ID
INNER JOIN Vehicle v 
    ON b.vehicle_id = v.Vehicle_ID
ORDER BY b.user_id, Booking_Rank;
GO