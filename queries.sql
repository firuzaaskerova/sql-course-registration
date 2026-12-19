-- Kurs qeydiyyatı: Q1-Q12
-- Faylları schema.sql, data.sql, queries.sql ardıcıllığı ilə icra edin.

-- Q1: Bütün tələbələri ada görə sırala (A-dan Z-yə).
SELECT student_id, full_name, email
FROM students
ORDER BY full_name;

-- Q2: Krediti 4 və daha çox olan kursları göstər.
SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: A hərfi ilə başlayan tələbələri LIKE ilə tap.
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'A%'
ORDER BY full_name;

-- Q4: Hər qeydiyyatı tələbə, kurs, semestr və qiymətlə göstər.
SELECT s.full_name,
       c.course_title,
       e.semester,
       e.academic_year,
       e.grade
FROM enrollments AS e
JOIN students AS s USING (student_id)
JOIN courses AS c USING (course_code)
ORDER BY s.full_name, c.course_title, e.academic_year;

-- Q5: Hər kursu müəllim və fakültə adı ilə göstər.
SELECT c.course_code,
       c.course_title,
       i.full_name AS instructor_name,
       d.department_name
FROM courses AS c
JOIN instructors AS i USING (instructor_id)
JOIN departments AS d ON d.department_id = c.department_id
ORDER BY c.course_code;

-- Q6: Hər kursdakı tələbə sayı; tələbəsiz kurslar da daxil.
SELECT c.course_code,
       c.course_title,
       COUNT(e.student_id) AS student_count
FROM courses AS c
LEFT JOIN enrollments AS e USING (course_code)
GROUP BY c.course_code, c.course_title
ORDER BY c.course_code;

-- Q7: Orta qiyməti hesabla, yalnız ən azı 3 tələbəsi olan kurslar üçün.
SELECT c.course_code,
       c.course_title,
       ROUND(AVG(e.grade), 2) AS average_grade
FROM courses AS c
JOIN enrollments AS e USING (course_code)
GROUP BY c.course_code, c.course_title
HAVING COUNT(*) >= 3
ORDER BY c.course_code;

-- Q8: Payız 2026-da 3-dən çox kurs götürən tələbələr.
SELECT s.student_id,
       s.full_name,
       COUNT(*) AS course_count
FROM students AS s
JOIN enrollments AS e USING (student_id)
WHERE e.semester = 'Payız'
  AND e.academic_year = 2026
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.full_name;

-- Q9: Orta qiyməti bütün qeydiyyatların ortasından yüksək olan tələbələr.
SELECT s.student_id,
       s.full_name,
       ROUND(AVG(e.grade), 2) AS average_grade
FROM students AS s
JOIN enrollments AS e USING (student_id)
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY average_grade DESC;

-- Q10: Hər tələbənin Payız 2026-da götürdüyü kreditlərin cəmi.
SELECT s.student_id,
       s.full_name,
       COALESCE(SUM(c.credits), 0) AS total_credits
FROM students AS s
LEFT JOIN enrollments AS e
       ON e.student_id = s.student_id
      AND e.semester = 'Payız'
      AND e.academic_year = 2026
LEFT JOIN courses AS c USING (course_code)
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC, s.full_name;

-- Q11: Nümunə düzəliş: S102 tələbəsinin CS101 qiymətini yenilə.
UPDATE enrollments
SET grade = 68
WHERE student_id = 'S102'
  AND course_code = 'CS101'
  AND semester = 'Payız'
  AND academic_year = 2026;

-- Q12: Nümunə silmə: S114-ü PHYS101 Yaz 2026 qeydiyyatından çıxar.
DELETE FROM enrollments
WHERE student_id = 'S114'
  AND course_code = 'PHYS101'
  AND semester = 'Yaz'
  AND academic_year = 2026;


