CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    major VARCHAR(50)
);

CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    credit INT
);

CREATE TABLE enrollments (
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    score NUMERIC(5,2)
);

--1. ALIAS: Liệt kê sinh viên, tên môn học và điểm
SELECT
    s.full_name AS "Tên sinh viên",
    c.course_name AS "Môn học",
    e.score AS "Điểm"
FROM students s
         JOIN enrollments e
             ON s.student_id = e.student_id
         JOIN courses c
             ON e.course_id = c.course_id;

--2. Aggregate Functions: Tính điểm trung bình, cao nhất, thấp nhất của từng sinh viên
SELECT
    s.full_name AS "Tên sinh viên",
    AVG(e.score) AS "Điểm trung bình",
    MAX(e.score) AS "Điểm cao nhất",
    MIN(e.score) AS "Điểm thấp nhất"
FROM students s
         JOIN enrollments e
             ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name;

-- 3. GROUP BY / HAVING: Tìm ngành học có điểm trung bình > 7.5
SELECT
    s.major AS "Ngành học",
    AVG(e.score) AS "Điểm trung bình ngành"
FROM students s
         JOIN enrollments e
             ON s.student_id = e.student_id
GROUP BY s.major
HAVING AVG(e.score) > 7.5;

--4. JOIN: Liệt kê chi tiết sinh viên, môn học, tín chỉ và điểm
SELECT
    s.full_name AS "Tên sinh viên",
    c.course_name AS "Tên môn học",
    c.credit AS "Số tín chỉ",
    e.score AS "Điểm"
FROM students s
         INNER JOIN enrollments e
             ON s.student_id = e.student_id
         INNER JOIN courses c
             ON e.course_id = c.course_id;

--5. Subquery: Tìm sinh viên có điểm trung bình > điểm trung bình toàn trường
SELECT
    s.full_name AS "Tên sinh viên",
    AVG(e.score) AS "Điểm trung bình cá nhân"
FROM students s
         JOIN enrollments e
             ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.score) > (
    -- Subquery: Tính điểm trung bình của toàn bộ các bản ghi điểm trong hệ thống
    SELECT AVG(score)
    FROM enrollments
);