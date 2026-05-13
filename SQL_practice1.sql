CREATE DATABASE DAILY_PRACTICE;
#Q.NO:1
#Second Highest SaLary

CREATE TABLE Employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    salary DECIMAL(10, 2)
);


INSERT INTO Employees (id, name, salary) VALUES (1, 'Alice', 50000.00);
INSERT INTO Employees (id, name, salary) VALUES (2, 'Bob', 60000.00);
INSERT INTO Employees (id, name, salary) VALUES (3, 'Charlie', 70000.00);
INSERT INTO Employees (id, name, salary) VALUES (4, 'David', 70000.00);
INSERT INTO Employees (id, name, salary) VALUES (5, 'Eve', 90000.00);

WITH CTE1 AS (SELECT id,name,salary,DENSE_RANK() OVER(ORDER BY salary DESC) AS RNK FROM Employees) SELECT id,name,salary FROM CTE1 WHERE RNK=2;


#Q.No:2
#Top 3 cities with highest sales per Month

CREATE TABLE sales (
    sale_id INT,
    city VARCHAR(50),
    sale_date DATE,
    amount INT
);

delete from sales where 1=1 and (sale_id <100 and sale_id>1);
SET SQL_SAFE_UPDATES = 0;

INSERT INTO sales VALUES
(1, 'Mumbai', '2024-01-10', 5000),
(2, 'Delhi', '2024-01-25', 6000),
(3, 'Bangalore', '2024-01-20', 10000),
(4, 'Mangalore', '2024-02-05', 2000),
(5, 'Mumbai', '2024-02-08', 4000),
(6, 'Patna', '2024-02-07', 3000),
(7, 'Mumbai', '2024-03-08', 5000),
(8, 'Patna', '2024-02-09', 3000),
(9, 'Mumbai', '2024-03-05', 5000);

WITH CTE1 AS 
(SELECT city,Month(sale_date) as Sale_month,sum(amount) as total,ROW_NUMBER() OVER(PARTITION BY MONTH(sale_date) ORDER BY sum(amount) DESC) 
AS RNK FROM sales
group by 1,2)
SELECT * FROM CTE1 WHERE RNK<=3;

#Q.No:3
#Total Sales in each city
SELECT city,sum(amount) as total FROM sales GROUP BY city ORDER BY total DESC;

#Find Employees who has same salary as someone in same department


CREATE TABLE employees2 (
emp_id INT,
emp_name VARCHAR(50),
salary INT,
department VARCHAR(50)
);

INSERT INTO employees2 VALUES
(1, 'Neha', 50000, 'HR'),
(2, 'Ravi', 70000, 'IT'),
(3, 'Aman', 50000, 'HR'),
(4, 'Pooja', 90000, 'IT'),
(5, 'Karan', 70000, 'IT');

SELECT 
    e2.emp_id, e2.emp_name, e2.salary,e2.department
FROM
    employees2 e1
        JOIN
    employees2 e2 ON e1.department = e2.department
WHERE
    e1.emp_name != e2.emp_name AND (e1.salary=e2.salary and e1.department=e2.department)
ORDER BY e1.salary;


#Q5
#Write a query for finding duplicates values

CREATE TABLE users (
    users_id INT,
    users_name VARCHAR(10),
    email VARCHAR(50)
);

INSERT INTO users (users_id, users_name, email) VALUES
(1, 'Sameer', 'sameer@gmail.com'),
(2, 'Anjali', 'anjali@gmail.com'),
(3, 'Sameer', 'sameer@gmail.com'),
(4, 'Rohan', 'rohan@gmail.com'),
(5, 'Rohan', 'rohan@gmail.com');

SELECT  users_name,email,count(email) as dup_emails FROM users GROUP BY 1,2 HAVING count(email)>1;


#Q6
#-Write a query to find employees and thier managers

CREATE TABLE employees3 (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    manager_id INT
);

INSERT INTO employees3 (employee_id, first_name, manager_id) VALUES
(1, 'John', NULL),
(2, 'Jane', 1),
(3, 'Doe', 1),
(4, 'Smith', 2),
(5, 'Emily', 2);

SELECT  
    e1.employee_id,e1.first_name as employee_name,e2.first_name as manager_name,e1.manager_id
FROM
   employees3 e1  LEFT JOIN employees3 e2 
ON 
   e1.manager_id=e2.employee_id;
   
   
SELECT users_id, users_name, email
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY users_name, email ORDER BY users_id) AS rn
    FROM users
) t
WHERE rn > 1;

#Q7
#Write a query to find percentage of gender?

#Create the table
CREATE TABLE Employees4 (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(100),
    Gender VARCHAR(10)
);


INSERT INTO Employees4 (EmployeeID, Name, Gender) VALUES (1, 'Alice', 'Male');
INSERT INTO Employees4 (EmployeeID, Name, Gender) VALUES (2, 'Bob', 'Male');
INSERT INTO Employees4 (EmployeeID, Name, Gender) VALUES (3, 'Charlie', 'Male');
INSERT INTO Employees4 (EmployeeID, Name, Gender) VALUES (4, 'Diana', 'Female');
INSERT INTO Employees4 (EmployeeID, Name, Gender) VALUES (5, 'Eve', 'Female');
INSERT INTO Employees4 (EmployeeID, Name, Gender) VALUES (6, 'Frank', 'Male');

SELECT round((SUM(CASE WHEN Gender="Male" THEN 1 ELSE 0 END)/count(*))*100,2) as Male_percentage,
round((SUM(CASE WHEN Gender="Female" THEN 1 ELSE 0 END)/count(*))*100,2) as Female_percentage
FROM Employees4;



#Q8
#write a query to find the salary contribution of each employee salary in department
CREATE TABLE employees5 (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2)
);


INSERT INTO employees5 (employee_id, name, department_id, salary) VALUES (1, 'Alice', 101, 50000);
INSERT INTO employees5 (employee_id, name, department_id, salary) VALUES (2, 'Bob', 101, 70000);
INSERT INTO employees5 (employee_id, name, department_id, salary) VALUES (3, 'Charlie', 102, 60000);
INSERT INTO employees5 (employee_id, name, department_id, salary) VALUES (4, 'Diana', 102, 80000);
INSERT INTO employees5 (employee_id, name, department_id, salary) VALUES (5, 'Eve', 103, 55000);
INSERT INTO employees5 (employee_id, name, department_id, salary) VALUES (6, 'Frank', 103, 75000);

SELECT employee_id,name,salary,department_id,
ROUND(salary/SUM(salary) OVER(PARTITION BY department_id)*100,2) as sal_contribution FROM employees5;


SELECT *,ROUND((SALARY)*100/(SUM(SALARY) OVER(PARTITION BY DEPARTMENT_ID),2)) AS SAL_PERCENT
FROM EMPLOYEES5;


#Q9
#Write a query to find the missing order in the data
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE
);

-- Insert sample data
INSERT INTO orders (order_id, order_date) VALUES (1, '2023-01-01');
INSERT INTO orders (order_id, order_date) VALUES (2, '2023-01-03');
INSERT INTO orders (order_id, order_date) VALUES (3, '2023-01-07');
INSERT INTO orders (order_id, order_date) VALUES (5, '2023-01-09');


WITH RECURSIVE CTE AS ( select 1 as num union all SELECT num+1 FROM cte where num+1<=(select max(order_id)from orders))
SELECT num from cte where num not in (select order_id from orders);


#Q10
#Write a query to replace the NULL with default value.

-- Create the departments table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

-- Insert values into the departments table
INSERT INTO departments (department_id, department_name) VALUES
(101, 'HR'),
(102, 'Finance'),
(103, 'IT');

#Create the employees table
CREATE TABLE employees6 (
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT
);

-- Insert values into the employees table
INSERT INTO employees6 (employee_id, name, department_id) VALUES
(1, 'Alice', 101),
(2, 'Bob', NULL),
(3, 'Charlie', 102),
(4, 'David', NULL);

SELECT employee_id,name,IFNULL(department_id,"No dept") FROM employees6;


#Q11
#Write a query to categorise the salary class

CREATE TABLE employees8(
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department_id INT,
    salary DECIMAL(10,2)
);

#Insert values into the employees table
INSERT INTO employees8 (employee_id, name, department_id, salary) VALUES
(1, 'Alice', 101, 50000),
(2, 'Bob', 102, 70000),
(3, 'Eve', 101, 100000),
(4, 'John', 103, 60000),
(5, 'Jane', 104, 80000),
(6, 'Doe', 103, 120000),
(7, 'Smith', 102, 55000),
(8, 'Emily', 101, 75000),
(9, 'Michael', 104, 95000),
(10, 'Sarah', 103, 65000);

SELECT employee_id,name,department_id,salary,
CASE WHEN salary<=60000 THEN "Low" WHEN salary<=80000 THEN "Medium" WHEN salary<=100000 THEN "High" ELSE "Very High" END AS salary_status
FROM employees8 ORDER BY salary;

#Q12
#Write a query to find the whether the given character is in string

CREATE TABLE Worker (
    worker_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50)
);

INSERT INTO Worker (worker_id, first_name, last_name, department) VALUES
(1, 'Amitabh', 'Bachchan', 'Acting'),
(2, 'John', 'Doe', 'Engineering'),
(3, 'Jane', 'Smith', 'Marketing');

SELECT worker_id,first_name,CASE WHEN first_name LIKE "%b%" THEN "YES" ELSE "NO" END AS Name_Contains FROM Worker;


#Q13
#Write a query to find the customers who have not done transactions last sixmonth

CREATE TABLE customers (
    customer_id INT,
    name VARCHAR(100)
);

CREATE TABLE transactions (
    transaction_id INT,
    customer_id INT,
    transaction_date DATE
);

-- Customers
INSERT INTO customers (customer_id, name) VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'Diana');

-- Transactions
INSERT INTO transactions (transaction_id, customer_id, transaction_date) VALUES
(101, 1, '2024-10-10'),
(102, 2, '2025-03-01'),
(103, 1, '2025-04-15'),
(104, 3, '2024-10-05');

SELECT 
    c.customer_id,c.name
FROM
    customers c
        LEFT JOIN
    transactions t ON c.customer_id = t.customer_id
GROUP BY c.customer_id , c.name
HAVING MAX(transaction_date) < DATE_SUB(CURRENT_DATE, INTERVAL 6 MONTH)
    OR MAX(transaction_date) IS NULL;


#Q14
#Write a query to find people who used more than 2 credit cards in a month

CREATE TABLE transactions2 (
    customer_id INT,
    card_id INT,
    transaction_date DATE
);


INSERT INTO transactions2 (customer_id, card_id, transaction_date) VALUES
(1, 101, '2025-01-05'),
(1, 102, '2025-01-10'),
(1, 103, '2025-01-15'),
(1, 101, '2025-02-05'),
(1, 102, '2025-02-10'),
(2, 201, '2025-01-07'),
(2, 202, '2025-01-08'),
(3, 301, '2025-03-01'),
(3, 302, '2025-03-02'),
(3, 303, '2025-03-03'),
(3, 304, '2025-03-04');

SELECT 
    customer_id,monthname(transaction_date) as month, COUNT(DISTINCT card_id) AS cards_used
FROM
    transactions2
GROUP BY 1 , MONTHname(transaction_date)
HAVING COUNT(Distinct card_id) >= 2;


#Q15
#Write a query to find the persons who joined in last 30 days?
drop table employees10;
CREATE TABLE Employees10 (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    join_date DATE
);

INSERT INTO Employees10 (emp_id, name, join_date) VALUES
(1, 'Alice', '2025-04-15'),
(2, 'Bob', '2025-03-10'),
(3, 'Charlie', '2025-05-05'),
(4, 'Diana', '2025-02-28'),
(5, 'Ethan', '2025-04-25'),
(6, 'Fiona', '2025-01-12'),
(7, 'George', '2025-05-10'),
(8,'phani','2026-05-01');

SELECT 
    emp_id, name, join_date
FROM
    employees10
WHERE
    join_date >= DATE_SUB(CURRENT_DATE(),
        INTERVAL 30 DAY);


#Q16
#Write a query to find the points table from match schedule table

CREATE TABLE Matches (
    team_1 VARCHAR(50),
    team_2 VARCHAR(50),
    winner VARCHAR(50)
);

INSERT INTO Matches VALUES ('Ind', 'Aus', 'Ind');
INSERT INTO Matches VALUES ('SA', 'Eng', 'Eng');
INSERT INTO Matches VALUES ('NZ', 'Aus', 'NZ');
INSERT INTO Matches VALUES ('Ind', 'SA', 'Ind');
INSERT INTO Matches VALUES ('Eng', 'NZ', 'NZ');
INSERT INTO Matches VALUES ('SA', 'Aus', 'SA');
INSERT INTO Matches VALUES ('Ind', 'NZ', 'NZ');
INSERT INTO Matches VALUES ('Eng', 'Aus', 'Eng');
INSERT INTO Matches VALUES ('SA', 'NZ', 'SA');
INSERT INTO Matches VALUES ('Ind', 'Eng', 'Ind');

WITH CTE1 AS
     (SELECT team_1 as team,CASE WHEN winner=team_1 THEN 1 ELSE 0 END AS win_status FROM Matches
     UNION ALL
     SELECT team_2 as team,CASE WHEN winner=team_2 THEN 1 ELSE 0 END AS win_status FROM Matches)
     SELECT team,count(*) as matches_played,sum(win_status) as matches_won,count(*)-sum(win_status) as matches_lose,sum(win_status)*2 as points
     FROM CTE1
     GROUP BY 1
     ORDER BY points DESC,team;
     
  
#Q17
#Write a query to find new coustomers and repeated customers?

CREATE Table customer_orders (
    customer_id INT,
    order_id INT,
    order_date DATE,
    order_amount DECIMAL(10,2)
);

INSERT INTO customer_orders (customer_id, order_id, order_date, order_amount) VALUES
(100, 200, '2022-01-01', 2000.00),
(101, 201, '2022-01-01', 3000.00),
(102, 202, '2022-01-01', 4000.00),
(100, 203, '2022-01-02', 2500.00),
(103, 204, '2022-01-02', 1500.00),
(104, 205, '2022-01-02', 3500.00),
(100, 206, '2022-01-03', 4500.00),
(103, 207, '2022-01-03', 5000.00),
(105, 208, '2022-01-03', 3000.00),
(106, 209, '2022-01-04', 2800.00);

WITH CTE1 AS (SELECT customer_id,order_date,
               CASE WHEN order_date=MIN(order_date) OVER(Partition by customer_id) THEN "New_Customer"
               ELSE "Repeated_Customer" END AS customer_status FROM customer_orders)
SELECT
      SUM(CASE WHEN customer_status="New_Customer" THEN 1 ELSE 0 END) AS cnt_new,
      SUM(CASE WHEN customer_status="Repeated_Customer" THEN 1 ELSE 0 END) AS cnt_rep FROM CTE1;
               
#Q18
#Write a query to remove numeric data from the rows
CREATE TABLE cleaned_strings (
id INT,
original_value VARCHAR(100)
);


INSERT INTO cleaned_strings (id, original_value)
VALUES
(1, '234abc9'),
(2, '3466bc');

SELECT REGEXP_REPLACE(original_value,'[0-9]','') as cleaned_text FROM  cleaned_strings;


#Q19
#Write a query to find who have freinds with total score of greater than 100

CREATE TABLE Results (
    PersonID INT,
    Name VARCHAR(50),
    Email VARCHAR(100),
    Score INT
);

CREATE TABLE Messages (
    PersonID INT,
    FriendID INT
);


-- Insert into Results
INSERT INTO Results (PersonID, Name, Email, Score) VALUES 
(1, 'Alice', 'alice2018@hotmail.com', 88),
(2, 'Bob', 'bob2018@hotmail.com', 11),
(3, 'Davis', 'davis2018@hotmail.com', 27),
(4, 'Tara', 'tara2018@hotmail.com', 45),
(5, 'John', 'john2018@hotmail.com', 63);

-- Insert into Messages
INSERT INTO Messages (PersonID, FriendID) VALUES 
(1, 2),
(1, 3),
(2, 1),
(2, 3),
(3, 5),
(4,2),
(4,3),
(4,5);

SELECT 
    R.PersonID, R.name, SUM(R.score) AS Total
FROM
    Results R
        JOIN
    Messages M ON R.PersonID = M.PersonID
GROUP BY 1 , 2
HAVING SUM(R.score) > 100;

#Q20
#write a query to find the cancellation rate on that day by unbanned users

CREATE TABLE Trips (
    id INT,
    client_id INT,
    driver_id INT,
    city_id INT,
    status VARCHAR(50),
    request_at DATE
);

INSERT INTO Trips (id, client_id, driver_id, city_id, status, request_at) VALUES 
(1, 1, 10, 1, 'completed', '2013-10-01'),
(2, 2, 11, 1, 'canceled_by_driver', '2013-10-01'),
(3, 3, 12, 1, 'canceled_by_client', '2013-10-01'),
(4, 4, 13, 1, 'completed', '2013-10-01'),
(5, 5, 14, 2, 'completed', '2013-10-02'),
(6, 6, 15, 2, 'canceled_by_driver', '2013-10-02'),
(7, 7, 16, 2, 'completed', '2013-10-03'),
(8, 8, 17, 2, 'canceled_by_client', '2013-10-03');

CREATE TABLE Users1 (
    id INT,
    banned VARCHAR(5),
    role VARCHAR(10) -- 'client' or 'driver'
);

INSERT INTO Users1 (id, banned, role) VALUES 
(1, 'No', 'client'),
(2, 'No', 'client'),
(3, 'No', 'client'),
(4, 'Yes', 'client'),
(5, 'No', 'client'),
(6, 'No', 'client'),
(7, 'No', 'client'),
(8, 'No', 'client'),
(10, 'No', 'driver'),
(11, 'Yes', 'driver'),
(12, 'No', 'driver'),
(13, 'No', 'driver'),
(14, 'No', 'driver'),
(15, 'No', 'driver'),
(16, 'No', 'driver'), 
(17, 'No', 'driver');


SELECT 
   Request_at,
   COUNT(CASE WHEN T.status IN ("canceled_by_driver","canceled_by_client") THEN 1 ELSE null END) AS Cancelled,
   COUNT(*) AS Total_trips,
   ROUND(COUNT(CASE WHEN T.status IN ("canceled_by_driver","canceled_by_client") THEN 1 ELSE null END)/COUNT(*)*100,2) AS Cancel_rate
FROM 
  Trips T JOIN Users1 U ON T.client_id=U.ID
  JOIN Users1 D ON T.Driver_id=D.id
WHERE
D.banned="No" AND U.banned="No"
GROUP BY Request_at;




#Q21
#Write an sql to find the students who scored same marks in both physics and chemistry

CREATE TABLE exams (
    student_id INT,
    subject VARCHAR(50),
    marks INT
);

INSERT INTO exams (student_id, subject, marks) VALUES 
(1, 'Chemistry', 81),
(1, 'Physics', 81),
(2, 'Chemistry', 79),
(2, 'Physics', 80),
(3, 'Chemistry', 74),
(3, 'Physics', 74),
(4, 'Physics', 64),
(4, 'Physics', 84);

SELECT 
 student_id,marks
FROM exams
WHERE subject in ("physics","chemistry")
GROUP BY 1,2
HAVING count(distinct subject)=2 AND count(distinct marks)=1;


#Write an sql query to find where cases are increasing

CREATE TABLE covid (
    city VARCHAR(50),
    day DATE,
    cases INT
);


INSERT INTO covid (city, day, cases) VALUES 
('DELHI', '2022-01-01', 100),
('DELHI', '2022-02-01', 200),
('DELHI', '2022-03-01', 300),
('MUMBAI', '2022-01-02', 150),
('MUMBAI', '2022-02-02', 250),
('MUMBAI', '2022-03-02', 350),
('BANGALORE', '2022-01-04', 200),
('BANGALORE', '2022-02-04', 300),
('BANGALORE', '2022-03-04', 200);


WITH CTE AS
(SELECT *,
  LEAD(cases) OVER(PARTITION BY city ORDER BY day) as cases_status FROM covid)
SELECT city FROM CTE GROUP BY city HAVING SUM(CASE WHEN cases_status IS NOT NULL AND cases_status<=cases THEN 1 ELSE 0 END)=0;

#Q23
#Write an SQL query to find company having 2 users , who speak  both  engliesh and german?

CREATE TABLE company_users (
    company_id INT,
    user_id INT,
    language VARCHAR(50)
);

INSERT INTO company_users (company_id, user_id, language) VALUES
(1, 1, 'German'),
(1, 1, 'English'),
(1, 2, 'English'),
(1, 3, 'German'),
(1, 3, 'English'),
(1, 4, 'English'),
(2, 5, 'English'),
(2, 5, 'German'),
(2, 5, 'Spanish');

WITH CTE AS  
  (SELECT company_id,user_id,COUNT(DISTINCT language) 
  FROM company_users 
  WHERE language IN ('German','English') 
  GROUP BY 1,2
  HAVING COUNT(DISTINCT language)=2)
  SELECT company_id FROM CTE GROUP BY company_id HAVING COUNT(DISTINCT user_id)>=2;
  
  
#Write an sql query to find the number of messages exchanges between each person per day
CREATE TABLE messages1 (
    sms_date DATE,
    sender VARCHAR(50),
    receiver VARCHAR(50),
    sms_no INT
);

INSERT INTO messages1 (sms_date, sender, receiver, sms_no) VALUES 
('2020-04-01', 'Avinash', 'Vibhor', 10),
('2020-04-01', 'Vibhor', 'Avinash', 20),
('2020-04-01', 'Pawan', 'Avinash', 30),
('2020-04-01', 'Pawan', 'Vibhor', 5),
('2020-04-01', 'Pawan', 'Deepak', 50);


WITH CTE AS 
(SELECT 
   sms_date,
   CASE WHEN sender<receiver THEN sender ELSE receiver END as Person1,
   CASE WHEN sender<receiver THEN receiver ELSE sender END as person2,
   sms_no  FROM messages1)
SELECT sms_date,person1,person2,SUM(sms_no) as excahnge_msgs FROM CTE GROUP BY 1,2,3;
     
     
     
     
     
     
     
     
     
     
     
	
     


