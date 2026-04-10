--South Africa Criminal Database - 30 SQL Questions (Questions Only)
--1. Display all records from the CriminalCases table.
select *
from [gauteng_police_station].[dbo].[south_africa_criminal_database]

--2. Count the total number of cases in the table.
SELECT COUNT(*) AS TotalCases 
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]

--3. Count the number of cases in each province.
SELECT COUNT(casenumber) 
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]

WHERE province

--4. Retrieve all cases where the crime type is Fraud.
SELECT *
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]

WHERE [CrimeType] = 'Fraud';

--5. Count the number of cases for each crime type.
SELECT 
    CrimeType, 
    COUNT(*) AS CaseCount
FROM  [gauteng_police_station].[dbo].[south_africa_criminal_database]
    
GROUP BY 
    CrimeType
ORDER BY 
    CaseCount DESC;

--6. Display all cases classified as High or Critical risk.

--7. Calculate the average Financial Score of all suspects.
SELECT AVG(FinancialScore) AS AverageFinancialScore
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
     ;

--8. Find the highest Estimated Fraud Amount recorded.
SELECT MAX(EstimatedFraudAmount_ZAR) AS HighestFraudAmount
FROM  [gauteng_police_station].[dbo].[south_africa_criminal_database]
     ;

--9. Retrieve the top 10 cases with the highest Estimated Fraud Amount.
SELECT TOP 10 
    crimetype, 
    Casestatus, 
    EstimatedFraudAmount_ZAR
FROM  [gauteng_police_station].[dbo].[south_africa_criminal_database]
     ;
    
ORDER BY 
    EstimatedFraudAmount_ZAR DESC;

--10. Display all cases where the suspect was arrested.
SELECT *
FROM  [gauteng_police_station].[dbo].[south_africa_criminal_database]



--11. Count how many suspects were arrested versus not arrested.

SELECT COUNT(*) AS Total
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
GROUP BY Arrested;
--12. Count the number of cases associated with each bank.
SELECT  COUNT(*) AS TotalCases
FROM  [gauteng_police_station].[dbo].[south_africa_criminal_database]
GROUP BY [BankInvolved];
--13. Calculate the total Estimated Fraud Amount per province.
SELECT Province, 
       SUM(EstimatedFraudAmount_ZAR) AS TotalFraudAmount
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
GROUP BY Province;
--14. Retrieve all suspects older than 50 years.
SELECT *
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
WHERE Age > 50;
--15. Calculate the average age of suspects per province.
SELECT Province, 
       AVG(Age) AS AverageAge
FROM  [gauteng_police_station].[dbo].[south_africa_criminal_database]
GROUP BY Province;
--16. Display all cases recorded from 2020 onwards.
SELECT *
FROM  [gauteng_police_station].[dbo].[south_africa_criminal_database]
WHERE courtdate >= '2020-01-01';

--17. Count how many cases resulted in a Convicted status.

SELECT COUNT(*) AS ConvictedCases
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
WHERE CaseStatus = 'Convicted';

--18. Retrieve all suspects with more than three previous offenses.
SELECT *
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
WHERE PreviousOffenses > 3;

--19. Show the distribution of cases by Risk Level.
SELECT RiskLevel, 
       COUNT(*) AS TotalCases
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
GROUP BY RiskLevel;

--20. Calculate the total Estimated Fraud Amount across all cases.
SELECT SUM(EstimatedFraudAmount_ZAR) AS TotalFraudAmount
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]

--21. Identify the province with the highest number of cases.

SELECT TOP 1 Province, COUNT(*) AS TotalCases
FROM  [gauteng_police_station].[dbo].[south_africa_criminal_database]
GROUP BY Province
ORDER BY TotalCases DESC;

--22. Retrieve the youngest suspect in the dataset.

SELECT TOP 1 *
FROM  [gauteng_police_station].[dbo].[south_africa_criminal_database]
ORDER BY Age ASC;

--23. Retrieve the oldest suspect in the dataset.

SELECT TOP 1 *
FROM  [gauteng_police_station].[dbo].[south_africa_criminal_database]
ORDER BY Age DESC;

--24. Count the number of cases handled by each investigating officer.

SELECT InvestigatingOfficer,
       COUNT(*) AS TotalCases
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
GROUP BY InvestigatingOfficer;

--25. Calculate the average Estimated Fraud Amount per crime type.

SELECT CrimeType,
       AVG(EstimatedFraudAmount_ZAR) AS AverageFraudAmount
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
GROUP BY CrimeType;

--26. Display all cases occurring in Gauteng province.

SELECT *
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
WHERE Province = 'Gauteng';

--27. Retrieve all Fraud cases classified as High risk.

SELECT *
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
WHERE CrimeType = 'Fraud'
  AND RiskLevel = 'High';

--28. Count the number of cases per year based on CrimeDate.

SELECT YEAR(CrimeDate) AS CrimeYear,
       COUNT(*) AS TotalCases
FROM  [gauteng_police_station].[dbo].[south_africa_criminal_database]
GROUP BY YEAR(CrimeDate)
ORDER BY CrimeYear;

--29. Display all suspects with a Financial Score below 500.

SELECT *
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
WHERE FinancialScore < 500;

--30. Identify the most common Crime Type
SELECT TOP 1 CrimeType,
       COUNT(*) AS TotalCases
FROM [gauteng_police_station].[dbo].[south_africa_criminal_database]
GROUP BY CrimeType
ORDER BY TotalCases DESC;
