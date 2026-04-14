--Product price query 
CREATE TABLE IF NOT EXISTS Employees(
      Emp_ID TEXT PRIMARY KEY,
      Emp_NAME TEXT,
      Emp_Salary INTEGER,
      Emp_JOB TEXT
);
INSERT INTO Employees(Emp_ID,Emp_NAME,Emp_Salary,Emp_Group)
VALUES
      ('1','Rakesh',32000,'15'),
      ('2','Raman',45000,'16'),
      ('3','Himanshu',25000,'14'),
      ('4','Hitesh',55000,'16'),
      ('5','Komal',50000,'11'),
      ('6','Suyash',90000,'12'),
      ('7','Priyanshi',80000,'12'),
      ('8','Aarav',26000,'13'),
      ('9','Preeti',35000,'13'),
      ('10','Gaurav',25000,'12');
SELECT Emp_NAME, Emp_Salary
      FROM Employees
      WHERE Emp_Salary = 
      (SELECT MIN(Emp_Salary) FROM Employees);
SELECT Emp_NAME, Emp_Salary
      FROM Employees
      WHERE Emp_Salary = 
      (SELECT MAX(Emp_Salary) FROM Employees);
SELECT MIN(Emp_Salary) FROM Employees;
SELECT MAX(Emp_Salary) FROM Employees;
SELECT Emp_NAME, Emp_Salary
      FROM Employees
      WHERE Emp_Salary = 25000 and Emp_Group = 14;
SELECT Emp_NAME, Emp_Salary
      FROM Employees
      WHERE Emp_Salary = 90000 or Emp_Group = 12;
SELECT Emp_NAME, Emp_Salary
      FROM Employees
      WHERE Emp_NAME LIKE "%h";
SELECT Emp_NAME, Emp_Salary
      FROM Employees
      WHERE Emp_NAME LIKE "R%";
