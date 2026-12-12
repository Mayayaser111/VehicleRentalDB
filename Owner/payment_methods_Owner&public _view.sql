SELECT payment_method ,COUNT(*) AS Number_of_Payments,SUM(amount) AS Total_Amount
FROM Payment 
GROUP BY payment_method;

GO

CREATE VIEW Owner_Public_View AS SELECT
Owner_ID,First_Name,Last_Name,Email,City,Street,Building_No
FROM Owner;

GO

SELECT * FROM Owner_Public_View

UPDATE Owner_Public_View 
SET City='Giza'
WHERE Owner_ID='O002'

SELECT * FROM Owner_Public_View