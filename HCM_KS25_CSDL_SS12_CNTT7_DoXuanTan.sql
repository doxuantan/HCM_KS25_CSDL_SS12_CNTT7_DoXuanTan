CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

INSERT  INTO Course
VALUES
('C00001', 'C++' , 3),
('C00002', 'Python' , 4),
('C00003', 'DATA BASE' , 3);
SELECT * FROM Course;

INSERT INTO Enrollment
VALUES
('S00001', 'C00001', 10 ),
('S00002', 'C00002', 8 ),
('S00003', 'C00003', 7 ),
('S00004', 'C00001', 10 ),
('S00005', 'C00002', 9 ),
('S00006', 'C00003', 8 ),
('S00007', 'C00002', 10 ),
('S00008', 'C00001', 10);



CREATE VIEW ViewStudentBasic AS
	SELECT s.StudentID, s.FullName, d.DeptName
FROM Student s
JOIN Department d ON s.DeptID = d.DeptID;

SELECT * FROM ViewStudentBasic;

-- CÂU 2
CREATE INDEX idxFullName  ON Student(FullName)
SELECT StudentID FROM Student
WHERE FullName = 'Tran Binh';


-- CÂU 3
DELIMITER $$
	CREATE PROCEDURE GetStudentsIT ()
    BEGIN
		SELECT s.FullName, d.DeptName
		FROM Student s
		JOIN Department d ON s.DeptID = d.DeptID
        WHERE d.DeptName = 'Information Technology';
	END $$
DELIMITER ;

CALL GetStudentsIT();

--  PHẦN B – KHÁ (3đ)
	CREATE VIEW  ViewStudentCountByDept AS
    SELECT d.DeptName, COUNT(s.StudentID) AS 'TotalStudents'
    FROM Department d 
    LEFT JOIN Student s ON d.DeptID = s.DeptID
    GROUP BY d.DeptName;

SELECT * FROM ViewStudentCountByDept WHERE TotalStudents = 
(SELECT MAX(TotalStudents) FROM ViewStudentCountByDept);




