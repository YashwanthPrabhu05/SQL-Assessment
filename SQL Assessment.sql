-- 1 & 2. Create and use database
CREATE DATABASE company_db;
USE company_db;
CREATE TABLE skills (
    skill_id INT IDENTITY(1,1) PRIMARY KEY,
    skill_name VARCHAR(20) NOT NULL,
    category VARCHAR(20)
);

-- 4. Show all databases
SELECT name FROM sys.databases;

-- 5. Show all tables
SELECT * FROM skills;

-- 6. Rename employee to staff
CREATE TABLE employee (
    emp_id INT IDENTITY(1,1) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    hire_date DATE,
    salary DECIMAL(10,2),
    dept_id INT,
     gender VARCHAR(20)
);
EXEC sp_rename 'staff', 'employee';

drop table employee;
-- 7. Insert Alice Green
INSERT INTO employee (first_name,last_name,email,hire_date,salary,dept_id,gender)
VALUES ('Yash','Prabhu','yash.prabhu@company.com','2005-03-04',62000.00,4,'Male');

-- 8. Insert multiple projects
CREATE TABLE project (
    project_name VARCHAR(50),
    budget DECIMAL,
    dept_id INT
);
INSERT INTO project (project_name,budget,dept_id)
VALUES ('Web Application',60000.00,2), ('Training Program',25000.00,1);

-- 9. Insert Sales dept
CREATE TABLE department (
    dept_name VARCHAR(50),
    location VARCHAR(50)
);
INSERT INTO department (dept_name,location) VALUES ('Sales','Boston');

-- 10. Insert Tom minimal
INSERT INTO employee (first_name,email) VALUES ('Vijay','Vijay@company.com');

-- 11. Select all employees
SELECT * FROM employee;

-- 12. Select specific columns
SELECT emp_id AS [Employee ID], first_name AS [Name], email AS [Email Address] FROM employee;

-- 13. Employees hired after Jan 1, 2023
SELECT * FROM employee WHERE hire_date > '2023-01-01';

-- 14. Projects budget > 40000
SELECT * FROM project WHERE budget > 40000 ORDER BY budget DESC;

-- 15. Distinct locations
SELECT DISTINCT location FROM department;

-- 16. Add phone_number column
ALTER TABLE employee ADD phone_number VARCHAR(15);

-- 17. Update John Doe salary
UPDATE employee SET salary = 65000.00 WHERE first_name='Tamil' AND last_name='Selvan';

-- 18. Set gender = Other for dept_id=2
UPDATE employee SET gender='Other' WHERE dept_id=2;

-- 19. Drop phone_number column
ALTER TABLE employee DROP COLUMN phone_number;

-- 20. Employees salary between 60000 and 80000
SELECT * FROM employee WHERE salary BETWEEN 60000 AND 80000;

-- 21. Employees name starts with J
SELECT * FROM employee WHERE first_name LIKE 'J%';

-- 22. Projects dept_id 1 or 2
SELECT * FROM project WHERE dept_id IN (1,2);

-- 23. Employees email not NULL
SELECT * FROM employee WHERE email IS NOT NULL;

-- 24. Departments not in NY or Chicago
SELECT * FROM department WHERE location NOT IN ('New York','Chicago');

-- 25. Employees hired in 2023
SELECT * FROM employee WHERE YEAR(hire_date)=2023;

-- 26. Total salary
SELECT SUM(salary) AS total_salary FROM employee;

-- 27. Average budget
SELECT AVG(budget) AS avg_budget FROM project;

-- 28. Highest salary
SELECT MAX(salary) AS highest_salary FROM employee;

-- 29. Count employees in IT dept
SELECT COUNT(*) AS it_count FROM employee WHERE dept_id=2;

-- 30. Minimum budget
SELECT MIN(budget) AS min_budget FROM project;

-- 31. Employees with dept name
SELECT e.*, d.dept_name FROM employee e JOIN department d ON e.dept_id=d.dept_id;

-- 32. Dept with count of employees
SELECT d.dept_name, COUNT(e.emp_id) AS employee_count
FROM department d LEFT JOIN employee e ON d.dept_id=e.dept_id
GROUP BY d.dept_name;

-- 33. Projects with dept name
SELECT p.project_name, d.dept_name FROM project p JOIN department d ON p.dept_id=d.dept_id;

-- 34. Employees in San Francisco dept
SELECT e.* FROM employee e JOIN department d ON e.dept_id=d.dept_id WHERE d.location='America';

-- 35. Departments with no projects
SELECT d.* FROM department d LEFT JOIN project p ON d.dept_id=p.dept_id WHERE p.project_id IS NULL;

-- 36. Full name
SELECT (first_name+' '+last_name) AS [Full Name] FROM employee;

-- 37. Dept name uppercase
SELECT UPPER(dept_name) FROM department;

-- 38. First 3 chars of email
SELECT LEFT(email,3) FROM employee;

-- 39. Absolute value
SELECT ABS(-50000);

-- 40. Round avg salary to 2 decimals
SELECT ROUND(AVG(salary),2) FROM employee;

-- 41. First 3 employees by hire_date desc
SELECT TOP 3 * FROM employee ORDER BY hire_date DESC;

-- 42. Second page employees (records 4–6)
SELECT * FROM (
  SELECT *, ROW_NUMBER() OVER (ORDER BY emp_id) AS rn FROM employee
) t WHERE rn BETWEEN 4 AND 6;

-- 43. Salary classification with IIF
SELECT first_name, salary, IIF(salary>=70000,'High','Low') AS salary_class FROM employee;

-- 44. Budget categories with CASE
SELECT project_name, budget,
  CASE WHEN budget>=60000 THEN 'Large'
       WHEN budget>=40000 THEN 'Medium'
       ELSE 'Small' END AS budget_category
FROM project;

-- 45. Total budget by dept
SELECT dept_id, SUM(budget) AS total_budget FROM project GROUP BY dept_id;

-- 46. Employee with longest first_name
SELECT TOP 1 first_name FROM employee ORDER BY LEN(first_name) DESC;

-- 47. Employees hired last 90 days from 2025-03-22
SELECT * FROM employee WHERE hire_date >= DATEADD(DAY,-90,'2025-03-22');

-- 48. Delete employees salary <60000
DELETE FROM employee WHERE salary<60000;

-- 49. Drop project table
DROP TABLE project;