-- Q1: Bütün tələbələri ada görə sırala (A → Z).
SELECT student_id, full_name, email FROM students ORDER BY full_name;
-- Q2: Krediti 4 və daha çox olan kurslar.
SELECT course_code, course_title, credits FROM courses WHERE credits >= 4 ORDER BY credits DESC;
-- Q3: Adı A hərfi ilə başlayan tələbələr (LIKE nümunəsi).
SELECT student_id, full_name FROM students WHERE full_name LIKE 'A%';
-- Q4: Hər qeydiyyatı tələbə adı, kurs adı, semestr və qiymətlə göstər.
SELECT s.full_name,c.course_title,e.semester,e.academic_year,e.grade FROM enrollments e JOIN students s USING(student_id) JOIN courses c USING(course_code) ORDER BY s.full_name,c.course_title;
-- Q5: Hər kursu müəllim və fakültə ilə göstər.
SELECT c.course_code,c.course_title,i.full_name AS instructor,d.department_name FROM courses c JOIN instructors i USING(instructor_id) JOIN departments d ON d.department_id=c.department_id ORDER BY c.course_code;
-- Q6: Hər kursdakı tələbə sayı, boş kurslar daxil.
SELECT c.course_code,c.course_title,COUNT(e.student_id) AS student_count FROM courses c LEFT JOIN enrollments e USING(course_code) GROUP BY c.course_code,c.course_title ORDER BY c.course_code;
-- Q7: Ən azı 3 tələbəsi olan kursların orta qiyməti.
SELECT c.course_code,c.course_title,ROUND(AVG(e.grade),2) AS average_grade FROM courses c JOIN enrollments e USING(course_code) GROUP BY c.course_code,c.course_title HAVING COUNT(*) >= 3;
-- Q8: Payız 2026-da 3-dən çox kurs götürən tələbələr.
SELECT s.student_id,s.full_name,COUNT(*) AS course_count FROM students s JOIN enrollments e USING(student_id) WHERE e.semester='Payız' AND e.academic_year=2026 GROUP BY s.student_id,s.full_name HAVING COUNT(*)>3;
-- Q9: Fərdi orta qiyməti bütün qeydiyyatların orta qiymətindən yüksək tələbələr.
SELECT s.student_id,s.full_name,ROUND(AVG(e.grade),2) AS average_grade FROM students s JOIN enrollments e USING(student_id) GROUP BY s.student_id,s.full_name HAVING AVG(e.grade)>(SELECT AVG(grade) FROM enrollments);
-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü kreditləri çoxdan aza göstər.
SELECT s.student_id,s.full_name,COALESCE(SUM(c.credits),0) AS total_credits FROM students s LEFT JOIN enrollments e ON e.student_id=s.student_id AND e.semester='Payız' AND e.academic_year=2026 LEFT JOIN courses c USING(course_code) GROUP BY s.student_id,s.full_name ORDER BY total_credits DESC,s.full_name;
-- Q11: Nümunə qiymət düzəlişi: S102-nin CS101 qiymətini yenilə.
UPDATE enrollments SET grade=68 WHERE student_id='S102' AND course_code='CS101' AND semester='Payız' AND academic_year=2026;
-- Q12: Nümunə çıxarılma: S114-ü PHYS101 Yaz 2026 qeydiyyatından sil.
DELETE FROM enrollments WHERE student_id='S114' AND course_code='PHYS101' AND semester='Yaz' AND academic_year=2026;


