-- =====================================================================
-- schema.sql — Tələbələrin kurslara qeydiyyatı (3NF dizaynı)
-- DBMS: PostgreSQL (kod MySQL 8 ilə də uyğundur)
-- İşlətmə ardıcıllığı: schema.sql -> data.sql -> queries.sql
-- =====================================================================

-- Faylı bir neçə dəfə işlətmək üçün köhnə cədvəlləri silirik.
-- Ardıcıllıq vacibdir: əvvəlcə başqa cədvələ istinad edən (uşaq) cədvəllər,
-- sonra istinad olunan (valideyn) cədvəllər silinir.
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS semesters;
DROP TABLE IF EXISTS departments;

-- ---------------------------------------------------------------------
-- 1. Fakültələr: hər fakültənin adı və binası yalnız BİR yerdə saxlanılır
-- ---------------------------------------------------------------------
CREATE TABLE departments (
    dept_id     INT           NOT NULL,
    dept_name   VARCHAR(100)  NOT NULL,
    building    VARCHAR(50)   NOT NULL,
    CONSTRAINT pk_departments PRIMARY KEY (dept_id),
    CONSTRAINT uq_departments_name UNIQUE (dept_name)
);

-- ---------------------------------------------------------------------
-- 2. Semestrlər: semestr adı ("Payız 2026") bir dəfə və eyni yazılışla
-- ---------------------------------------------------------------------
CREATE TABLE semesters (
    semester_id    INT          NOT NULL,
    semester_name  VARCHAR(20)  NOT NULL,
    start_date     DATE         NOT NULL,
    end_date       DATE         NOT NULL,
    CONSTRAINT pk_semesters PRIMARY KEY (semester_id),
    CONSTRAINT uq_semesters_name UNIQUE (semester_name),
    CONSTRAINT chk_semesters_dates CHECK (end_date > start_date)
);

-- ---------------------------------------------------------------------
-- 3. Tələbələr: ad, soyad və e-poçt hər tələbə üçün bir dəfə
-- ---------------------------------------------------------------------
CREATE TABLE students (
    student_id  VARCHAR(10)   NOT NULL,
    first_name  VARCHAR(50)   NOT NULL,
    last_name   VARCHAR(50)   NOT NULL,
    email       VARCHAR(100)  NOT NULL,
    CONSTRAINT pk_students PRIMARY KEY (student_id),
    CONSTRAINT uq_students_email UNIQUE (email)
);

-- ---------------------------------------------------------------------
-- 4. Tələbə telefonları (1NF: çoxqiymətli "Phones" sütunu ayrıldı)
--    Bir tələbənin bir neçə telefonu ola bilər (1 : N)
-- ---------------------------------------------------------------------
CREATE TABLE student_phones (
    student_id    VARCHAR(10)  NOT NULL,
    phone_number  VARCHAR(20)  NOT NULL,
    CONSTRAINT pk_student_phones PRIMARY KEY (student_id, phone_number),
    CONSTRAINT fk_phones_student FOREIGN KEY (student_id)
        REFERENCES students (student_id) ON DELETE CASCADE
);

-- ---------------------------------------------------------------------
-- 5. Müəllimlər: hər müəllim bir fakültəyə aiddir (departments 1 : N instructors)
-- ---------------------------------------------------------------------
CREATE TABLE instructors (
    instructor_id  INT           NOT NULL,
    first_name     VARCHAR(50)   NOT NULL,
    last_name      VARCHAR(50)   NOT NULL,
    email          VARCHAR(100)  NOT NULL,
    dept_id        INT           NOT NULL,
    CONSTRAINT pk_instructors PRIMARY KEY (instructor_id),
    CONSTRAINT uq_instructors_email UNIQUE (email),
    CONSTRAINT fk_instructors_dept FOREIGN KEY (dept_id)
        REFERENCES departments (dept_id)
);

-- ---------------------------------------------------------------------
-- 6. Kurslar: hər kurs bir fakültəyə aiddir və onu bir müəllim tədris edir
-- ---------------------------------------------------------------------
CREATE TABLE courses (
    course_code    VARCHAR(10)   NOT NULL,
    course_title   VARCHAR(100)  NOT NULL,
    credits        INT           NOT NULL,
    dept_id        INT           NOT NULL,
    instructor_id  INT           NOT NULL,
    CONSTRAINT pk_courses PRIMARY KEY (course_code),
    CONSTRAINT chk_courses_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_dept FOREIGN KEY (dept_id)
        REFERENCES departments (dept_id),
    CONSTRAINT fk_courses_instructor FOREIGN KEY (instructor_id)
        REFERENCES instructors (instructor_id)
);

-- ---------------------------------------------------------------------
-- 7. Qeydiyyatlar: students və courses arasında çox-çox (M : N) əlaqəni
--    həll edən birləşdirici cədvəl. Hər sətir = bir tələbə, bir kurs, bir semestr.
-- ---------------------------------------------------------------------
CREATE TABLE enrollments (
    enrollment_id  INT           NOT NULL,
    student_id     VARCHAR(10)   NOT NULL,
    course_code    VARCHAR(10)   NOT NULL,
    semester_id    INT           NOT NULL,
    grade          DECIMAL(5,2),            -- NULL = qiymət hələ yazılmayıb
    CONSTRAINT pk_enrollments PRIMARY KEY (enrollment_id),
    -- Eyni tələbə eyni semestrdə eyni kursa iki dəfə yazıla bilməz:
    CONSTRAINT uq_enrollment_once UNIQUE (student_id, course_code, semester_id),
    CONSTRAINT chk_enrollments_grade CHECK (grade BETWEEN 0 AND 100),
    CONSTRAINT fk_enrollments_student FOREIGN KEY (student_id)
        REFERENCES students (student_id),
    CONSTRAINT fk_enrollments_course FOREIGN KEY (course_code)
        REFERENCES courses (course_code),
    CONSTRAINT fk_enrollments_semester FOREIGN KEY (semester_id)
        REFERENCES semesters (semester_id)
);
