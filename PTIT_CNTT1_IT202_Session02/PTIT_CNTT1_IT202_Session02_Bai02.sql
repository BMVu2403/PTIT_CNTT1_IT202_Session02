CREATE DATABASE IF NOT EXISTS schooldb;
USE schooldb;

DROP TABLE IF EXISTS Subject;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    CHECK (credits > 0)
);

INSERT INTO Student (student_id, full_name) VALUES
('SV01', 'Nguyễn Văn A'),
('SV02', 'Trần Văn B'),
('SV03', 'Lê Thị C');

INSERT INTO Subject (subject_id, subject_name, credits) VALUES
('MH01', 'Cơ sở dữ liệu', 3),
('MH02', 'Lập trình C', 4),
('MH03', 'Mạng máy tính', 3);

SELECT * FROM Student;
SELECT * FROM Subject;
