CREATE DATABASE StudentManager;

use StudentManager;

CREATE TABLE Class(
ClassID int not null AUTO_INCREMENT PRIMARY KEY,
ClassName VARCHAR(10) not NULL,
StartDate DATE not null,
ClassStatus bit
);

CREATE TABLE Student(
StudentID int not null AUTO_INCREMENT PRIMARY KEY,
StudentName VARCHAR(10) not NULL,
Address     VARCHAR(20) NOT NULL,
Phone       VARCHAR(20) ,
StudentStatus bit,
ClassID        int not null,
foreign key (ClassID) references Class(ClassID)
);
 CREATE TABLE Sub(
 SubID int not null AUTO_INCREMENT PRIMARY KEY,
 SubName VARCHAR(20) not null,
 Credit TINYINT     NOT NULL DEFAULT 1 CHECK ( Credit >= 1 ),
 SubStatus  bit default 1
 
 );
 
 CREATE TABLE Mark(
MarkID int not null AUTO_INCREMENT PRIMARY KEY,
 SubID INT not null,
 StudentID int not null,
 Mark  FLOAT   DEFAULT 0 CHECK ( Mark BETWEEN 0 AND 100),
 ExamTimes TINYINT DEFAULT 1,
 UNIQUE(SubID, StudentID),
 foreign key (SubID) references Sub(SubID),
 foreign key (StudentID) references Student(StudentID)
 
 );
 
 INSERT into Class
 VALUES(1, 'A1', '2008-12-20', 1);
 INSERT into Class
 VALUES(2, 'A2', '2008-12-22', 1); 
 INSERT into Class
 VALUES(3, 'A3', '2008-12-24', 0);
 
 INSERT INTO Student(StudentName, Address, Phone, StudentStatus, ClassId)
 VALUES ('Hung', 'Ha Noi', '0912113113', 1, 1);
 INSERT INTO Student (StudentName, Address, StudentStatus, ClassId)
VALUES ('Hoa', 'Hai phong', 1, 1);
INSERT INTO Student (StudentName, Address, Phone, StudentStatus, ClassId)
VALUES ('Manh', 'HCM', '0123123123', 0, 2);

INSERT into Sub
VALUES (1, 'CF', 5, 1),
 (2, 'C', 6, 1),
 (3, 'HDJ', 5, 1),
 (4, 'RDBMS', 10, 1);
 
 INSERT into Mark(SubId, StudentId, Mark, ExamTimes)
 VALUES (1, 1, 8, 1),
 (1, 2, 10, 2),
 (2, 1, 12, 1);
 
 SELECT*
 FROM Student;
 
 SELECT * FROM Student 
 WHERE StudentStatus = TRUE;
 
 SELECT * FROM Sub
 WHERE Credit < 10;
 
 SELECT S.StudentID, S.StudentName, C.ClassName
 FROM Student S 
 join class C 
 on S.ClassID = C.ClassID
 where C.ClassName = "A1";
 
 SELECT S.StudentID, S.StudentName, Sub.SubName, M.Mark
 FROM Student S
 Join Mark M
 on S.StudentID = M. StudentID
 join Sub Sub
 on M.SubID = Sub.SubID
 WHERE Sub.SubName = "CF";
 
SELECT * FROM Student
WHERE substring(StudentName,1,1) = "H";

SELECT * FROM Class
WHERE StartDate > '2008-11-30' ;
 
 SELECT *
 from Sub
 WHERE Credit BETWEEN 3 and 5;
 
SELECT S.StudentName, C.ClassID
from Student S
join Class C 
on S.ClassID = C.ClassID;

SELECT S.StudentName , Sub.SubName, M.Mark
FROM Student S
JOIN Mark M 
on S.StudentID = M.StudentID
Join Sub Sub
on M.SubID = Sub.SubID
ORDER BY 
M.Mark DESC,
S.StudentName ASC; 

SELECT Address, COUNT(StudentID) as 'Số lượng học viên'
 FROM studentmanager.student
 group by Address;
 
 SELECT student.StudentID, student.StudentName, AVG(mark.mark) 
FROM student
JOIN mark
ON mark.StudentID = student.StudentID
group by student.StudentID, student.StudentName
having AVG(mark.mark) >15;

SELECT student.StudentID, student.StudentName, AVG(mark.mark) 
FROM student
JOIN mark
ON mark.StudentID = student.StudentID
group by student.StudentID, student.StudentName
having AVG(mark.Mark) >= all (select AVG(mark.Mark) from mark group by mark.StudentID);

select sub.subid, sub.subname, sub.Credit
from sub
order by  sub.Credit Desc
limit 1;

select sub.SubID, sub.subname, mark.mark
from sub 
join mark
on sub.SubID = mark.SubID
order by mark.Mark desc
limit 1; 

select student.StudentID, student.StudentName, AVG(mark.Mark)
from student
JOIN mark
on student.StudentID = mark.StudentID
group by student.StudentID, student.StudentName
order by AVG(mark.Mark) desc