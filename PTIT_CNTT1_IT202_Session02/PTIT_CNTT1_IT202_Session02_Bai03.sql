USE schooldb;

DROP TABLE IF EXISTS Enrollment;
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

CREATE TABLE Enrollment (
    student_id VARCHAR(10) NOT NULL,
    subject_id VARCHAR(10) NOT NULL,
    enroll_date DATE NOT NULL,

    PRIMARY KEY (student_id, subject_id),

    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id)
        REFERENCES Student(student_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_enrollment_subject
        FOREIGN KEY (subject_id)
        REFERENCES Subject(subject_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

INSERT INTO Student (student_id, full_name) VALUES
('SV01', 'Nguyễn Văn A'),
('SV02', 'Trần Văn B'),
('SV03', 'Lê Thị C');

INSERT INTO Subject (subject_id, subject_name, credits) VALUES
('MH01', 'Cơ sở dữ liệu', 3),
('MH02', 'Lập trình C', 4),
('MH03', 'Mạng máy tính', 3);

INSERT INTO Enrollment (student_id, subject_id, enroll_date) VALUES
('SV01', 'MH01', '2024-09-01'),
('SV01', 'MH02', '2024-09-02'),
('SV02', 'MH01', '2024-09-01'),
('SV03', 'MH03', '2024-09-03');

SELECT s.student_id, s.full_name, sub.subject_name, e.enroll_date
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Subject sub ON e.subject_id = sub.subject_id
ORDER BY s.student_id;
