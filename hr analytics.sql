
select top 100 *
from [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
select*into employeeAttrition
from [dbo].[WA_Fn-UseC_-HR-Employee-Attrition]
select top 100 *from employeeAttrition

------------------ 1. Overall Employee Summary ------------------
SELECT COUNT(*) AS TotalEmployees FROM EmployeeAttrition;

------------------ 2. Total Attrition Count ------------------
SELECT COUNT(*) AS AttritionCount 
FROM EmployeeAttrition 
WHERE Attrition = 1

------------------ 3. Attrition Rate ------------------
SELECT 
 (SELECT COUNT(*) FROM EmployeeAttrition WHERE Attrition=1) * 100.0 /
 (SELECT COUNT(*) FROM EmployeeAttrition) AS AttritionRate;

------------------ 4. Department-wise Attrition ------------------
SELECT Department, COUNT(*) AS DeptAttrition
FROM EmployeeAttrition 
WHERE Attrition=1
GROUP BY Department;

------------------ 5. Gender-wise Attrition ------------------
SELECT Gender, COUNT(*) AS GenderAttrition
FROM EmployeeAttrition
WHERE Attrition=1
GROUP BY Gender;

------------------ 6. Job Role-wise Attrition ------------------
SELECT JobRole, COUNT(*) AS JobRoleAttrition
FROM EmployeeAttrition
WHERE Attrition=1
GROUP BY JobRole;

------------------ 7. Average Income Analysis ------------------
SELECT Attrition, AVG(MonthlyIncome) AS AvgIncome
FROM EmployeeAttrition
GROUP BY Attrition;

------------------ 8. Education Field-wise Attrition ------------------
SELECT EducationField, COUNT(*) AS EduAttrition
FROM EmployeeAttrition
WHERE Attrition=1
GROUP BY EducationField;

------------------ 9. Experience vs Attrition ------------------
SELECT YearsAtCompany, COUNT(*) AS CountEmployees
FROM EmployeeAttrition
WHERE Attrition=1
GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;

------------------ 10. Age Group-wise Attrition ------------------
SELECT 
 CASE 
   WHEN Age BETWEEN 18 AND 25 THEN '18-25'
   WHEN Age BETWEEN 26 AND 35 THEN '26-35'
   WHEN Age BETWEEN 36 AND 45 THEN '36-45'
   ELSE '46+'
 END AS AgeGroup,
 COUNT(*) AS AgeAttrition
FROM EmployeeAttrition
WHERE Attrition=1
GROUP BY 
 CASE 
   WHEN Age BETWEEN 18 AND 25 THEN '18-25'
   WHEN Age BETWEEN 26 AND 35 THEN '26-35'
   WHEN Age BETWEEN 36 AND 45 THEN '36-45'
   ELSE '46+'
 END;

------------------ 11. Overtime-wise Attrition ------------------
SELECT OverTime, COUNT(*) AS OverTimeAttrition
FROM EmployeeAttrition
WHERE Attrition=1
GROUP BY OverTime;

--------12. Attrition by Marital Status--------------

SELECT MaritalStatus, COUNT(*) AS MaritalStatusAttrition
FROM EmployeeAttrition
WHERE Attrition = 1
GROUP BY MaritalStatus;

 ----------13. Attrition by Job Satisfaction----------

SELECT JobSatisfaction, COUNT(*) AS SatisfactionAttrition
FROM EmployeeAttrition
WHERE Attrition = 1
GROUP BY JobSatisfaction;

-------------14. Attrition vs Overtime + Income (High-Value Insight)---------

SELECT OverTime, AVG(MonthlyIncome) AS AvgIncome, COUNT(*) AS AttritionCount
FROM EmployeeAttrition
WHERE Attrition=1
GROUP BY OverTime;
