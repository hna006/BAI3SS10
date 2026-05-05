CREATE  DATABASE BAI3SS10;
USE BAI3SS10;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Dept_ID INT,
    Full_Name VARCHAR(100),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Dept_ID INT,
    Amount DECIMAL(10,2),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

INSERT INTO Departments VALUES 
(1, 'Nội'), (2, 'Ngoại');
INSERT INTO Patients VALUES 
(101, 1, 'Nguyen Van A'), (102, 1, 'Tran Thi B'), (103, 2, 'Le Van C');
INSERT INTO Invoices VALUES 
(1, 1, 500.00), (2, 1, 300.00), (3, 2, 800.00);
CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name,
    COUNT(DISTINCT p.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
LEFT JOIN Patients p ON d.Dept_ID = p.Dept_ID
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;
SELECT * FROM Department_Revenue_View;
UPDATE Department_Revenue_View
SET Total_Revenue = 999999
WHERE Dept_Name = 'Nội';




