CREATE DATABASE EmployeeDB;
USE EmployeeDB;

CREATE TABLE Employees (
    EmployeeId INT PRIMARY KEY AUTO_INCREMENT,
    EmployeeName VARCHAR(100) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    City VARCHAR(50),
    JoiningDate DATE,
    IsActive BIT DEFAULT 1
);

INSERT INTO Employees
(EmployeeName, Department, Salary, City, JoiningDate)
VALUES
('Rahul', 'IT', 55000, 'Hyderabad', '2023-01-15'),
('Priya', 'HR', 45000, 'Bangalore', '2022-06-10'),
('Ahmed', 'IT', 75000, 'Chennai', '2021-03-20'),
('Sneha', 'Finance', 65000, 'Hyderabad', '2023-08-12'),
('Arjun', 'Sales', 35000, 'Mumbai', '2024-02-18'),
('Ayesha', 'HR', 50000, 'Chennai', '2022-11-25'),
('Kiran', 'IT', 90000, 'Bangalore', '2020-05-14'),
('Divya', 'Finance', 70000, 'Mumbai', '2021-09-30'),
('Rohit', 'Sales', 40000, 'Hyderabad', '2024-01-10'),
('Neha', 'IT', 60000, 'Pune', '2023-07-22');

-- Retrieve all employees
SELECT * FROM Employees;
DESCRIBE Employees;

-- Display only employee names and salaries
SELECT EmployeeName, Salary
FROM Employees;

-- Retrieve employees working in IT
SELECT * FROM Employees
WHERE Department = 'IT';

-- Retrieve employees earning more than ₹50,000
SELECT * FROM Employees
WHERE Salary > 50000;

-- Retrieve employees living in Hyderabad
SELECT * FROM Employees
WHERE City = 'Hyderabad';

-- Retrieve employees earning between ₹40,000 and ₹70,000.
SELECT * FROM Employees
WHERE Salary BETWEEN 40000 AND 70000;

-- Retrieve employees whose names start with 'A'
SELECT * FROM Employees
WHERE EmployeeName LIKE 'A%';

--  Retrieve employees belonging to IT or HR
SELECT * FROM Employees
WHERE Department IN ('IT', 'HR');

-- Retrieve employees who joined after 1 January 2023
SELECT * FROM Employees
WHERE JoiningDate > '2023-01-01';

--  Display employees in descending order of salary
SELECT * FROM Employees
ORDER BY Salary DESC;

-- Retrieve the top three highest-paid employees
SELECT * FROM Employees
ORDER BY Salary DESC
LIMIT 3;

--  Display distinct department names
SELECT DISTINCT Department
FROM Employees;

-- Retrieve employees working in IT and earning above ₹60,000
SELECT * FROM Employees
WHERE Department = 'IT'
AND Salary > 60000;

-- Retrieve employees who do not belong to Sales
SELECT * FROM Employees
WHERE Department != 'Sales';

-- Retrieve employees who do not belong to Sales
SELECT * FROM Employees
WHERE EmployeeName LIKE '%a';


--

-- Update Rahul's salary to 65000
UPDATE Employees
SET Salary = 65000
WHERE EmployeeName = 'Rahul';

-- Increase IT employees salary by 10%
UPDATE Employees
SET Salary = Salary * 1.10
WHERE Department = 'IT';

-- Change Priya's city to Hyderabad
UPDATE Employees
SET City = 'Hyderabad'
WHERE EmployeeName = 'Priya';

-- Transfer Arjun from Sales to Marketing
UPDATE Employees
SET Department = 'Marketing'
WHERE EmployeeName = 'Arjun';

-- Mark Rohit as inactive
UPDATE Employees
SET IsActive = 0
WHERE EmployeeName = 'Rohit';

-- Increase salaries below 50000 by 5000
UPDATE Employees
SET Salary = Salary + 5000
WHERE Salary < 50000;

-- Change Bangalore city values to Bengaluru
UPDATE Employees
SET City = 'Bengaluru'
WHERE City = 'Bangalore';

delete from Employees
where EmployeeName='Neha';


delete from Employees
where Isactive=0;


delete from Employees
where salary<45000;


delete from Employees
where Department='Finance';

select * from Employees;


select count(*) as Employeecount
from Employees;


select max(Salary) as Max_salary , min(Salary) as Min_salary
from Employees;


select avg(salary) as Avg_salary
from Employees;

select sum(salary) as Total_Montly_Expenditure
from Employees;


select department,count(*) as Department_count
from Employees
group by Department;

select department,avg(salary) as Avg_salary
from Employees
group by Department;

select department,count(*) as Employee_count
from Employees
group by department
having count(*)>2;


select max(salary) as Secondhighestsalary
from employees
where salary<(select max(salary) from employees);

select * from employees;