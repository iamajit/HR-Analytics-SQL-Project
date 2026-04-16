-- 1. Which departments have the highest employee count?
SELECT TOP (100) PERCENT dbo.Departments.DepartmentName, dbo.Employees.DepartmentID, COUNT(*) AS EmployeeCount
FROM     dbo.Employees INNER JOIN
                  dbo.Departments ON dbo.Employees.DepartmentID = dbo.Departments.DepartmentID
GROUP BY dbo.Employees.DepartmentID, dbo.Departments.DepartmentName
ORDER BY EmployeeCount DESC;

-- 2. What is the average salary by department?
    SELECT dbo.Departments.DepartmentName, dbo.Employees.DepartmentID, AVG(dbo.Employees.Salary) AS AvgSalary
    FROM     dbo.Employees INNER JOIN
    dbo.Departments ON dbo.Employees.DepartmentID = dbo.Departments.DepartmentID
    GROUP BY dbo.Employees.DepartmentID, dbo.Departments.DepartmentName

-- 3. Which employees earn above department average?
SELECT E.EmployeeID, E.Salary,D.DepartmentName,D.AvgSalary
FROM Employees E
JOIN (
   SELECT dbo.Departments.DepartmentName, dbo.Employees.DepartmentID, AVG(dbo.Employees.Salary) AS AvgSalary
    FROM     dbo.Employees INNER JOIN
    dbo.Departments ON dbo.Employees.DepartmentID = dbo.Departments.DepartmentID
    GROUP BY dbo.Employees.DepartmentID, dbo.Departments.DepartmentName
) D ON E.DepartmentID = D.DepartmentID
WHERE E.Salary > D.AvgSalary;

-- 4. Which employees recently joined (last 6 months)?
SELECT * FROM Employees
WHERE HireDate >= DATEADD(MONTH, -6, GETDATE());

-- 5. Attrition rate overall
SELECT ROUND((COUNT(*)*100.0/(SELECT COUNT(*) FROM Employees)),2) AS AttritionRate
FROM Employees WHERE EmploymentStatus='Resigned';

-- 6. Attendance rate per employee
SELECT EmployeeID,
SUM(CASE WHEN AttendanceStatus='Present' THEN 1 ELSE 0 END)*100.0/COUNT(*) AS Rate
FROM Attendance GROUP BY EmployeeID;

-- 7. Identify employees with low attendance (<85%)
SELECT EmployeeID,Rate FROM (
 SELECT EmployeeID,
 SUM(CASE WHEN AttendanceStatus='Present' THEN 1 ELSE 0 END)*100.0/COUNT(*) AS Rate
 FROM Attendance GROUP BY EmployeeID
) t WHERE Rate < 85;

-- 8. Who are frequent late comers(>30 minute)?
SELECT EmployeeID, COUNT(*) AS LateDays
FROM Attendance WHERE LateMinutes > 30
GROUP BY EmployeeID ORDER BY LateDays DESC;

-- 9.Top 10 Employees with highest overtime
SELECT TOP 10 EmployeeID, SUM(OvertimeHours) as Overtime
FROM Attendance GROUP BY EmployeeID ORDER BY SUM(OvertimeHours) DESC;

-- 10. Peak absence day of week
SELECT  DATEPART(WEEKDAY, AttendanceDate) as Daynumber,DATENAME(WEEKDAY, AttendanceDate) DaysName, COUNT(*) TotalAbsent
FROM Attendance WHERE AttendanceStatus='Absent'
GROUP BY DATEPART(WEEKDAY, AttendanceDate),DATENAME(WEEKDAY, AttendanceDate)
order by Daynumber;

-- 11. Top 10 employees with most leave
SELECT TOP 10 EmployeeID, SUM(TotalDays) AS Days
FROM Leave_Records GROUP BY EmployeeID ORDER BY Days DESC;

-- 12. Employees with excessive leave (>15 days)
SELECT EmployeeID,SUM(TotalDays) as TotalLeave FROM Leave_Records
GROUP BY EmployeeID HAVING SUM(TotalDays) > 15;

-- 13. Monthly leave trend
SELECT DATENAME(MONTH,LeaveStartDate) MonthsName,MONTH(LeaveStartDate) MonthNumber, COUNT(*) Total
FROM Leave_Records GROUP BY DATENAME(MONTH,LeaveStartDate),MONTH(LeaveStartDate)
order by MONTH(LeaveStartDate)

-- 14. Highest paid employee yearly
SELECT TOP 1 EmployeeID, SUM(NetSalary) YearlySalary
FROM Payroll GROUP BY EmployeeID ORDER BY SUM(NetSalary) DESC;

-- 15. Payroll vs department
    SELECT TOP (100) PERCENT dbo.Departments.DepartmentName, E.DepartmentID, SUM(P.NetSalary) AS NetSalary
    FROM     dbo.Payroll AS P INNER JOIN
    dbo.Employees AS E ON P.EmployeeID = E.EmployeeID INNER JOIN
    dbo.Departments ON E.DepartmentID = dbo.Departments.DepartmentID
    GROUP BY E.DepartmentID, dbo.Departments.DepartmentName
    ORDER BY E.DepartmentID

-- 16. Best performer per department
SELECT * FROM (
 SELECT E.DepartmentID, P.EmployeeID, KPI_Score,
 ROW_NUMBER() OVER (PARTITION BY E.DepartmentID ORDER BY KPI_Score DESC) rn
 FROM Employees E JOIN Performance_Reviews P ON E.EmployeeID=P.EmployeeID
) t WHERE rn=1;

-- 17. Rank employees by salary
SELECT EmployeeID, Salary,
RANK() OVER (ORDER BY Salary DESC) RankSal
FROM Employees;

-- 18. Employees working most weekends
SELECT EmployeeID, COUNT(*) TotalDays
FROM Attendance
WHERE DATENAME(WEEKDAY, AttendanceDate)='Sunday'
GROUP BY EmployeeID;

-- 19. Running payroll total
SELECT EmployeeID, PayMonth,
SUM(NetSalary) OVER (PARTITION BY EmployeeID ORDER BY PayMonth) RunningTotal
FROM Payroll;