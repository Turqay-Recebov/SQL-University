-- =====================================================================
-- data.sql — Nümunə (uydurma) məlumatlar
-- Əvvəlcə schema.sql işlədilməlidir.
-- Ardıcıllıq: əvvəl valideyn cədvəllər, sonra onlara istinad edən cədvəllər.
-- =====================================================================

-- ---------------------------------------------------------------------
-- Fakültələr (5 sətir, minimum 4)
-- ---------------------------------------------------------------------
INSERT INTO departments (dept_id, dept_name, building) VALUES
(1, 'Kompüter elmləri', 'A korpusu'),
(2, 'Riyaziyyat',       'C korpusu'),
(3, 'İqtisadiyyat',     'B korpusu'),
(4, 'Fizika',           'D korpusu'),
(5, 'Xarici dillər',    'E korpusu');

-- ---------------------------------------------------------------------
-- Semestrlər (2 fərqli semestr)
-- ---------------------------------------------------------------------
INSERT INTO semesters (semester_id, semester_name, start_date, end_date) VALUES
(1, 'Yaz 2026',   '2026-02-09', '2026-06-12'),
(2, 'Payız 2026', '2026-09-15', '2026-12-31');

-- ---------------------------------------------------------------------
-- Tələbələr (17 sətir, minimum 15)
-- S117 heç bir kursa yazılmayıb (yeni qəbul olunub)
-- ---------------------------------------------------------------------
INSERT INTO students (student_id, first_name, last_name, email) VALUES
('S101', 'Aysel',  'Məmmədova',       'aysel@uni.edu'),
('S102', 'Tural',  'Kərimov',         'tural@uni.edu'),
('S103', 'Leyla',  'Hüseynova',       'leyla@uni.edu'),
('S104', 'Anar',   'Səfərov',         'anar@uni.edu'),
('S105', 'Nərmin', 'Abbasova',        'nermin@uni.edu'),
('S106', 'Kamran', 'Rəhimov',         'kamran@uni.edu'),
('S107', 'Günel',  'Səmədova',        'gunel@uni.edu'),
('S108', 'Orxan',  'Hacıyev',         'orxan@uni.edu'),
('S109', 'Arzu',   'Mustafayeva',     'arzu@uni.edu'),
('S110', 'Elvin',  'Bağırov',         'elvin@uni.edu'),
('S111', 'Səbinə', 'Cəfərova',        'sebine@uni.edu'),
('S112', 'Rəşad',  'Novruzov',        'resad@uni.edu'),
('S113', 'Fidan',  'Allahverdiyeva',  'fidan@uni.edu'),
('S114', 'Emin',   'Zeynalov',        'emin@uni.edu'),
('S115', 'Aytən',  'İbrahimova',      'ayten@uni.edu'),
('S116', 'Vüsal',  'Hümbətov',        'vusal@uni.edu'),
('S117', 'Zəhra',  'Məlikova',        'zehra@uni.edu');

-- ---------------------------------------------------------------------
-- Tələbə telefonları (bəzi tələbələrin 2 nömrəsi var)
-- ---------------------------------------------------------------------
INSERT INTO student_phones (student_id, phone_number) VALUES
('S101', '050-111-2233'),
('S101', '055-444-5566'),
('S102', '070-222-3344'),
('S103', '051-333-4455'),
('S103', '077-666-7788'),
('S104', '050-234-5678'),
('S105', '055-345-6789'),
('S105', '012-410-2233'),
('S106', '070-456-7890'),
('S107', '051-567-8901'),
('S108', '077-678-9012'),
('S108', '050-789-0123'),
('S109', '055-890-1234'),
('S110', '070-901-2345'),
('S111', '051-012-3456'),
('S112', '050-123-4567'),
('S113', '055-135-7913'),
('S114', '070-246-8024'),
('S115', '077-357-9135'),
('S116', '050-468-0246'),
('S117', '055-579-1357');

-- ---------------------------------------------------------------------
-- Müəllimlər (7 sətir, minimum 6)
-- ---------------------------------------------------------------------
INSERT INTO instructors (instructor_id, first_name, last_name, email, dept_id) VALUES
(1, 'Rauf',   'Həsənov',   'r.hasanov@uni.edu',   1),
(2, 'Nicat',  'İsmayılov', 'n.ismayilov@uni.edu', 1),
(3, 'Lalə',   'Əliyeva',   'l.aliyeva@uni.edu',   2),
(4, 'Elçin',  'Babayev',   'e.babayev@uni.edu',   2),
(5, 'Fərid',  'Quliyev',   'f.quliyev@uni.edu',   3),
(6, 'Samirə', 'Rzayeva',   's.rzayeva@uni.edu',   4),
(7, 'Günay',  'Nəsirova',  'g.nasirova@uni.edu',  5);

-- ---------------------------------------------------------------------
-- Kurslar (11 sətir, minimum 10)
-- CS350-yə heç kim yazılmayıb (yeni kurs).
-- MATH220 Riyaziyyat fakültəsinin kursudur, amma onu Kompüter elmləri
-- müəllimi tədris edir — kursun fakültəsi müəllimin fakültəsindən asılı deyil.
-- ---------------------------------------------------------------------
INSERT INTO courses (course_code, course_title, credits, dept_id, instructor_id) VALUES
('CS101',   'Proqramlaşdırmaya giriş', 4, 1, 1),
('CS205',   'Verilənlər bazası',       3, 1, 2),
('CS210',   'Məlumat strukturları',    4, 1, 1),
('CS350',   'Maşın öyrənməsinə giriş', 3, 1, 2),
('MATH101', 'Riyazi analiz I',         5, 2, 4),
('MATH201', 'Xətti cəbr',              3, 2, 3),
('MATH220', 'Diskret riyaziyyat',      3, 2, 2),
('ECON110', 'Mikroiqtisadiyyat',       3, 3, 5),
('ECON120', 'Makroiqtisadiyyat',       3, 3, 5),
('PHYS101', 'Ümumi fizika I',          4, 4, 6),
('ENG101',  'Akademik ingilis dili',   2, 5, 7);

-- ---------------------------------------------------------------------
-- Qeydiyyatlar (56 sətir, minimum 40; 2 fərqli semestr)
-- semester_id: 1 = Yaz 2026, 2 = Payız 2026
-- S102 MATH201 kursunu Yaz 2026-da keçə bilməyib və Payız 2026-da yenidən götürüb.
-- S101, S103, S105, S108 Payız 2026-da 3-dən çox kurs götürüb.
-- ---------------------------------------------------------------------
INSERT INTO enrollments (enrollment_id, student_id, course_code, semester_id, grade) VALUES
-- Köhnə cədvəldən gələn sətirlər
(1,  'S101', 'CS101',   2, 91),
(2,  'S101', 'MATH201', 2, 78),
(3,  'S102', 'CS101',   2, 65),
(4,  'S102', 'CS205',   2, 88),
(5,  'S103', 'MATH201', 2, 95),
(6,  'S103', 'ECON110', 1, 82),
-- Yaz 2026
(7,  'S101', 'MATH101', 1, 84),
(8,  'S102', 'MATH101', 1, 58),
(9,  'S102', 'MATH201', 1, 45),
(10, 'S104', 'CS101',   1, 72),
(11, 'S104', 'MATH101', 1, 66),
(12, 'S105', 'ECON110', 1, 90),
(13, 'S105', 'ENG101',  1, 94),
(14, 'S106', 'CS101',   1, 55),
(15, 'S107', 'ECON110', 1, 77),
(16, 'S108', 'MATH101', 1, 88),
(17, 'S108', 'PHYS101', 1, 81),
(18, 'S109', 'ENG101',  1, 69),
(19, 'S110', 'CS101',   1, 83),
(20, 'S111', 'ECON110', 1, 61),
(21, 'S112', 'MATH101', 1, 73),
(22, 'S113', 'MATH101', 1, 97),
(23, 'S115', 'ENG101',  1, 85),
-- Payız 2026
(24, 'S101', 'CS205',   2, 86),
(25, 'S101', 'ENG101',  2, 92),
(26, 'S102', 'MATH201', 2, 71),
(27, 'S103', 'CS101',   2, 89),
(28, 'S103', 'PHYS101', 2, 93),
(29, 'S103', 'ENG101',  2, 98),
(30, 'S103', 'CS210',   2, 87),
(31, 'S104', 'CS205',   2, 74),
(32, 'S104', 'CS210',   2, 68),
(33, 'S105', 'ECON120', 2, 88),
(34, 'S105', 'MATH201', 2, 79),
(35, 'S105', 'MATH220', 2, 84),
(36, 'S105', 'CS101',   2, 91),
(37, 'S106', 'CS210',   2, 52),
(38, 'S106', 'MATH220', 2, 60),
(39, 'S107', 'ECON120', 2, 80),
(40, 'S107', 'ENG101',  2, 75),
(41, 'S108', 'CS205',   2, 95),
(42, 'S108', 'CS210',   2, 90),
(43, 'S108', 'MATH220', 2, 92),
(44, 'S108', 'MATH201', 2, 85),
(45, 'S109', 'ECON120', 2, 70),
(46, 'S110', 'CS205',   2, 79),
(47, 'S110', 'MATH220', 2, 81),
(48, 'S111', 'ECON120', 2, 64),
(49, 'S112', 'MATH201', 2, 57),
(50, 'S113', 'CS101',   2, 96),
(51, 'S113', 'MATH201', 2, 99),
(52, 'S114', 'CS101',   2, 62),
(53, 'S114', 'ENG101',  2, 70),
(54, 'S115', 'ECON110', 2, 87),
(55, 'S116', 'CS101',   2, 48),
(56, 'S116', 'MATH101', 2, 59);
