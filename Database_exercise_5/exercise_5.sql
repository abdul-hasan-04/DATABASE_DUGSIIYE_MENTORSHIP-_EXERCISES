CREATE TABLE enrollements(
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    FOREIGN KEY(student_id) REFERENCES students(id),
    FOREIGN KEY(course_id) REFERENCES courses(id),
)

INSERT INTO students (id, name)
VALUES
(1, 'Ahmed'),
(2, 'Ali'),
(3, 'Hassan'),
(4, 'Ayaan'),
(5, 'Fatima');

INSERT INTO courses (id, title)
VALUES
(10, 'HTML'),
(20, 'JavaScript'),
(30, 'React'),
(40, 'Python');

INSERT INTO enrollements (student_id, course_id)
VALUES
(1, 10),
(1, 20),
(2, 10),
(2, 30),
(3, 40),
(4, 20);

SELECT students.name,students.email FROM students
INNER JOIN enrollements ON students.id = enrollements.student_id
SELECT students.name, courses.name FROM students
LEFT JOIN enrollements ON students.id = enrollements.student_id
LEFT JOIN courses ON courses.id = enrollements.course_id

SELECT courses.name, COUNT(*) AS total_students
FROM students
LEFT JOIN enrollements
    ON students.id = enrollements.student_id
LEFT JOIN courses
    ON courses.id = enrollements.course_id
GROUP BY courses.id, courses.name;
