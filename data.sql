-- Nümunə məlumatlar: bütün adlar və ünvanlar uydurmadır.
-- Fakültələr
INSERT INTO departments (
    department_id,
    department_name,
    building
) VALUES
    (1, 'Kompüter elmləri', 'A korpusu'),
    (2, 'Riyaziyyat', 'C korpusu'),
    (3, 'İqtisadiyyat', 'B korpusu'),
    (4, 'Fizika', 'D korpusu');
-- Tələbələr
INSERT INTO students (
    student_id,
    full_name,
    email
) VALUES
    ('S101', 'Aysel Məmmədova', 'aysel.mammadova@example.edu'),
    ('S102', 'Tural Kərimov', 'tural.kerimov@example.edu'),
    ('S103', 'Leyla Hüseynova', 'leyla.huseynova@example.edu'),
    ('S104', 'Murad Əliyev', 'murad.aliyev@example.edu'),
    ('S105', 'Nigar Rzayeva', 'nigar.rzayeva@example.edu'),
    ('S106', 'Kamran Quliyev', 'kamran.quliyev@example.edu'),
    ('S107', 'Günel Abbasova', 'gunel.abbasova@example.edu'),
    ('S108', 'Orxan Həsənli', 'orxan.hasanli@example.edu'),
    ('S109', 'Zəhra İsmayılova', 'zahra.ismayilova@example.edu'),
    ('S110', 'Elvin Cəfərov', 'elvin.jafarov@example.edu'),
    ('S111', 'Fidan Məlikova', 'fidan.malikova@example.edu'),
    ('S112', 'Rəşad Babayev', 'rashad.babayev@example.edu'),
    ('S113', 'Aminə Süleymanlı', 'amina.suleymanli@example.edu'),
    ('S114', 'Cavid Əhmədov', 'javid.ahmadov@example.edu'),
    ('S115', 'Samirə Vəliyeva', 'samira.valiyeva@example.edu');
-- Tələbə telefonları
INSERT INTO student_phones (
    student_id,
    phone
) VALUES
    ('S101', '050-111-2233'),
    ('S101', '055-444-5566'),
    ('S102', '070-222-3344'),
    ('S103', '051-333-4455'),
    ('S103', '077-666-7788'),
    ('S104', '050-101-2020'),
    ('S105', '055-202-3030'),
    ('S106', '070-303-4040'),
    ('S107', '051-404-5050'),
    ('S108', '077-505-6060'),
    ('S109', '050-606-7070'),
    ('S110', '055-707-8080'),
    ('S111', '070-808-9090'),
    ('S112', '051-909-1010'),
    ('S113', '077-111-2121'),
    ('S114', '050-212-3131');
-- Müəllimlər
INSERT INTO instructors (
    instructor_id,
    full_name,
    department_id
) VALUES
    (1, 'Rauf Həsənov', 1),
    (2, 'Nərmin İsmayılova', 1),
    (3, 'Lalə Əliyeva', 2),
    (4, 'Fərid Quliyev', 3),
    (5, 'Aydan Məmmədli', 4),
    (6, 'Elçin Kərimov', 2);
-- Kurslar
INSERT INTO courses (
    course_code,
    course_title,
    credits,
    department_id,
    instructor_id
) VALUES
    ('CS101', 'Proqramlaşdırmaya giriş', 4, 1, 1),
    ('CS205', 'Verilənlər bazası', 3, 1, 2),
    ('CS220', 'Alqoritmlər', 4, 1, 1),
    ('MATH201', 'Xətti cəbr', 3, 2, 3),
    ('MATH210', 'Ehtimal nəzəriyyəsi', 3, 2, 6),
    ('ECON110', 'Mikroiqtisadiyyat', 3, 3, 4),
    ('ECON205', 'Statistika', 4, 3, 4),
    ('PHYS101', 'Fizikaya giriş', 4, 4, 5),
    ('PHYS220', 'Elektronika', 3, 4, 5),
    ('CS310', 'Kompüter şəbəkələri', 3, 1, 2),
    ('ECON305', 'Beynəlxalq iqtisadiyyat', 3, 3, 4);
-- Qeydiyyatlar
INSERT INTO enrollments (
    student_id,
    course_code,
    semester,
    academic_year,
    grade
) VALUES
    ('S101', 'CS101', 'Payız', 2026, 91),
    ('S101', 'MATH201', 'Payız', 2026, 78),
    ('S101', 'CS205', 'Payız', 2026, 88),
    ('S101', 'ECON110', 'Payız', 2026, 84),
    ('S102', 'CS101', 'Payız', 2026, 65),
    ('S102', 'CS205', 'Payız', 2026, 88),
    ('S102', 'MATH201', 'Payız', 2026, 72),
    ('S102', 'PHYS101', 'Payız', 2026, 81),
    ('S103', 'MATH201', 'Payız', 2026, 95),
    ('S103', 'ECON110', 'Yaz', 2026, 82),
    ('S103', 'CS101', 'Payız', 2026, 89),
    ('S104', 'CS101', 'Payız', 2026, 76),
    ('S104', 'CS220', 'Payız', 2026, 83),
    ('S104', 'MATH210', 'Yaz', 2026, 80),
    ('S105', 'CS205', 'Payız', 2026, 93),
    ('S105', 'CS220', 'Payız', 2026, 87),
    ('S105', 'ECON205', 'Payız', 2026, 91),
    ('S106', 'ECON110', 'Payız', 2026, 74),
    ('S106', 'ECON205', 'Payız', 2026, 86),
    ('S106', 'MATH210', 'Payız', 2026, 79),
    ('S107', 'PHYS101', 'Payız', 2026, 90),
    ('S107', 'PHYS220', 'Payız', 2026, 85),
    ('S107', 'CS101', 'Yaz', 2026, 88),
    ('S108', 'CS310', 'Payız', 2026, 92),
    ('S108', 'CS205', 'Payız', 2026, 81),
    ('S108', 'CS220', 'Payız', 2026, 94),
    ('S109', 'MATH201', 'Payız', 2026, 87),
    ('S109', 'MATH210', 'Payız', 2026, 91),
    ('S109', 'ECON110', 'Yaz', 2026, 77),
    ('S110', 'PHYS101', 'Payız', 2026, 68),
    ('S110', 'PHYS220', 'Payız', 2026, 73),
    ('S111', 'ECON205', 'Payız', 2026, 96),
    ('S111', 'ECON110', 'Payız', 2026, 89),
    ('S112', 'CS101', 'Yaz', 2026, 80),
    ('S112', 'CS205', 'Yaz', 2026, 85),
    ('S113', 'MATH201', 'Yaz', 2026, 93),
    ('S113', 'CS220', 'Yaz', 2026, 90),
    ('S114', 'PHYS101', 'Yaz', 2026, 82),
    ('S114', 'ECON205', 'Yaz', 2026, 88),
    ('S113', 'CS101', 'Payız', 2026, 86);


