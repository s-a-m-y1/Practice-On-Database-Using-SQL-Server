use HR_Database;
Select * from Employees;
Select ID , firstname ,lastname ,MonthlySalary from Employees;
--Select ID , MonthlySalary
--where MonthlySalary<=10000;
SELECT ID, MonthlySalary
FROM Employees 
WHERE MonthlySalary < 1000 or  MonthlySalary < 1500
--where ID =100;


select ID , firstname , lastname  from Employees;