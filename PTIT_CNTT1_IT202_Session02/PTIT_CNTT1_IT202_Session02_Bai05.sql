CREATE TABLE Score (
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    process_score DECIMAL(4,2) NOT NULL,
    final_score DECIMAL(4,2) NOT NULL,

    /* Khóa chính ghép:
       Mỗi sinh viên chỉ có 1 kết quả / 1 môn */
    PRIMARY KEY (student_id, subject_id),

    /* Ràng buộc điểm từ 0 đến 10 */
    CONSTRAINT chk_process_score
        CHECK (process_score BETWEEN 0 AND 10),

    CONSTRAINT chk_final_score
        CHECK (final_score BETWEEN 0 AND 10),

    /* Khóa ngoại */
    CONSTRAINT fk_score_student
        FOREIGN KEY (student_id)
        REFERENCES Student(student_id),

    CONSTRAINT fk_score_subject
        FOREIGN KEY (subject_id)
        REFERENCES Subject(subject_id)
);
