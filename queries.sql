-- =====================================================================
-- queries.sql — Qeydiyyat ofisinin sorğuları
-- Əvvəlcə schema.sql, sonra data.sql işlədilməlidir.
-- Q1–Q10 yalnız oxuyur; Q11 və Q12 məlumatı dəyişir (UPDATE / DELETE).
-- =====================================================================


-- Q1: Bütün tələbələri ada görə sıralayın (A → Z).
SELECT student_id, first_name, last_name, email
FROM students
ORDER BY first_name ASC, last_name ASC;


-- Q2: Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;


-- Q3: Adı verilmiş hərflə başlayan tələbələri tapın (LIKE istifadə edin).
--     Nümunədə hərf 'A'-dır; başqa hərf üçün 'A%' hissəsini dəyişin.
SELECT student_id, first_name, last_name
FROM students
WHERE first_name LIKE 'A%'
ORDER BY first_name;


-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin (JOIN).
SELECT e.enrollment_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_title,
       sem.semester_name,
       e.grade
FROM enrollments e
JOIN students  s   ON s.student_id    = e.student_id
JOIN courses   c   ON c.course_code   = e.course_code
JOIN semesters sem ON sem.semester_id = e.semester_id
ORDER BY sem.start_date, student_name, c.course_title;


-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.
SELECT c.course_code,
       c.course_title,
       CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
       d.dept_name
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.dept_id       = c.dept_id
ORDER BY c.course_code;


-- Q6: Hər kursdakı tələbələrin sayını göstərin, 0 tələbəsi olan kurslar da daxil olmaqla
--     (LEFT JOIN + GROUP BY). Kursu iki dəfə götürən tələbə bir dəfə sayılır (DISTINCT).
SELECT c.course_code,
       c.course_title,
       COUNT(DISTINCT e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
ORDER BY student_count DESC, c.course_code;


-- Q7: Hər kursun orta qiymətini göstərin, yalnız ən azı 3 tələbəsi olan kurslar üçün (HAVING).
SELECT c.course_code,
       c.course_title,
       COUNT(DISTINCT e.student_id) AS student_count,
       ROUND(AVG(e.grade), 2)       AS avg_grade
FROM courses c
JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
HAVING COUNT(DISTINCT e.student_id) >= 3
ORDER BY avg_grade DESC;


-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       COUNT(*) AS course_count
FROM enrollments e
JOIN students  s   ON s.student_id    = e.student_id
JOIN semesters sem ON sem.semester_id = e.semester_id
WHERE sem.semester_name = 'Payız 2026'
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC, s.student_id;


-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tapın (alt sorğu).
--     "Bütün tələbələrin orta qiyməti" = enrollments cədvəlindəki bütün qiymətlərin ortası.
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       ROUND(AVG(e.grade), 2) AS student_avg,
       (SELECT ROUND(AVG(grade), 2) FROM enrollments) AS overall_avg
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY student_avg DESC;


-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       SUM(c.credits) AS total_credits
FROM enrollments e
JOIN students  s   ON s.student_id    = e.student_id
JOIN courses   c   ON c.course_code   = e.course_code
JOIN semesters sem ON sem.semester_id = e.semester_id
WHERE sem.semester_name = 'Payız 2026'
GROUP BY s.student_id, s.first_name, s.last_name
ORDER BY total_credits DESC, s.student_id;


-- Q11: UPDATE — qiymət səhv daxil edilib: Tural Kərimovun (S102) Payız 2026-dakı
--      CS101 qiyməti 65 yox, 70 olmalıdır.
UPDATE enrollments
SET grade = 70
WHERE student_id  = 'S102'
  AND course_code = 'CS101'
  AND semester_id = (SELECT semester_id FROM semesters WHERE semester_name = 'Payız 2026');

-- Yoxlama: dəyişiklikdən sonra qiymət 70 olmalıdır
SELECT student_id, course_code, semester_id, grade
FROM enrollments
WHERE student_id = 'S102' AND course_code = 'CS101';


-- Q12: DELETE — tələbə kursdan çıxır: Emin Zeynalov (S114) Payız 2026-da
--      ENG101 kursundan çıxır, həmin bir qeydiyyat silinir.
DELETE FROM enrollments
WHERE student_id  = 'S114'
  AND course_code = 'ENG101'
  AND semester_id = (SELECT semester_id FROM semesters WHERE semester_name = 'Payız 2026');

-- Yoxlama: S114-ün yalnız CS101 qeydiyyatı qalmalıdır
SELECT student_id, course_code, semester_id, grade
FROM enrollments
WHERE student_id = 'S114';
