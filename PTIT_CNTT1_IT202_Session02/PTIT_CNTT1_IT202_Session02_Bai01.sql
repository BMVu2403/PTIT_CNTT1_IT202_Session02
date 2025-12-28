USE schooldb;

CREATE TABLE IF NOT EXISTS Class (
    class_id VARCHAR(10) PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    school_year VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    class_id VARCHAR(10),
    CONSTRAINT fk_student_class
        FOREIGN KEY (class_id)
        REFERENCES Class(class_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

SELECT DATABASE();
SHOW TABLES;

INSERT INTO Class VALUES ('CT01', 'CNTT 01', '2024-2025');

INSERT INTO Student VALUES ('SV01', 'Nguyễn Văn A', '2003-05-10', 'CT01');

SELECT s.student_id, s.full_name, c.class_name
FROM Student s
JOIN Class c ON s.class_id = c.class_id;
