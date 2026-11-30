create database crt;
use crt;
CREATE TABLE STUDENT (  
    StudentID INT,  
    Name VARCHAR(50),  
    Branch VARCHAR(20)  
);  
INSERT INTO STUDENT VALUES  
(1, 'Ashish', 'CSE'),  
(2, 'Prashant', 'IT'),  
(3, 'Help4Code', 'CSE'),  
(4, 'Trisha', 'ECE');  
CREATE TABLE MARKS (    
    StudentID INT,    
    Subject VARCHAR(30),    
    Marks INT    
);    
    
INSERT INTO MARKS VALUES    
(1, 'DBMS', 85),    
(2, 'DBMS', 72),    
(3, 'DBMS', 60),    
(5, 'DBMS', 90);
SELECT S.Name, M.Subject, M.Marks  
FROM STUDENT S  
INNER JOIN MARKS M ON S.StudentID = M.StudentID;  
SELECT S.Name, M.Subject, M.Marks  
FROM STUDENT S  
LEFT JOIN MARKS M ON S.StudentID = M.StudentID;  
SELECT S.Name, M.Subject, M.Marks  
FROM STUDENT S  
RIGHT JOIN MARKS M ON S.StudentID = M.StudentID;  

SELECT A.Name AS Student1, B.Name AS Student2, A.Branch  
FROM STUDENT A, STUDENT B  
WHERE A.Branch = B.Branch AND A.Name <> B.Name;  
SELECT S.Name, M.Subject  
FROM STUDENT S  
CROSS JOIN MARKS M;  
SELECT S.Name, M.Subject, M.Marks  
FROM STUDENT S, MARKS M  
WHERE S.StudentID = M.StudentID; 
SELECT *
FROM Student S
LEFT JOIN Marks M
ON S.StudentID = M.StudentID
UNION
SELECT *
FROM Student S
RIGHT JOIN Marks M
ON S.StudentID = M.StudentID;

create table employee(emp_ID int primary key, name varchar(50), dept_ID int);
create table department(dept_ID int primary key, department_name varchar(50));
insert into employee values(101,"John",1), (102,"Alice", 2),(103,"Bob",3),(104,"David",NULL);
insert into department values(1,"HR"), (2,"IT"),(4,"Finance");
select * from employee;
select * from department;
select e.emp_ID, e.name, d.department_name from employee e inner join department d on e.dept_ID = d.dept_ID;
select e.emp_ID, e.name, d.department_name from employee e left join department d on e.dept_ID = d.dept_ID;
select e.emp_ID, e.name, d.department_name from employee e right join department d on e.dept_ID = d.dept_ID;
