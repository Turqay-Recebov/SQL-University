## Layihənin qısa təsviri

Universitetin Qeydiyyat ofisi bütün qeydiyyat məlumatını bir böyük cədvəldə saxlayırdı. Bu cədvəl
normallaşdırılıb (1NF → 2NF → 3NF) və 7 cədvəldən ibarət relyasiyalı verilənlər bazası ilə əvəz edilib:

| Cədvəl | Təyinatı |
|---|---|
| `departments` | Fakültələr və onların binaları |
| `semesters` | Semestrlər (ad, başlama və bitmə tarixi) |
| `students` | Tələbələr (ad, soyad, unikal e-poçt) |
| `student_phones` | Tələbələrin telefon nömrələri (bir tələbə — bir neçə nömrə) |
| `instructors` | Müəllimlər (hər biri bir fakültəyə aiddir) |
| `courses` | Kurslar (kredit, fakültə, müəllim) |
| `enrollments` | Qeydiyyatlar — `students` və `courses` arasında çox-çox əlaqəni həll edən cədvəl |

## Repozitoriyanın strukturu

```
sql-course-registration/
|-- README.md           bu fayl
|-- normalization.pdf   Hissə 1 — anomaliyalar, 1NF, 2NF, 3NF addımları
|-- er_diagram.png      Hissə 2 — son 3NF dizaynının ER diaqramı
|-- schema.sql          Hissə 3 — CREATE TABLE əmrləri və məhdudiyyətlər
|-- data.sql            Hissə 4 — nümunə məlumatlar (INSERT)
|-- queries.sql         Hissə 5 — Q1–Q12 sorğuları
```

## Necə işlətmək

Fayllar **mütləq bu ardıcıllıqla** işlədilməlidir:

**`schema.sql` → `data.sql` → `queries.sql`**

`schema.sql` köhnə cədvəlləri `DROP TABLE IF EXISTS` ilə sildiyi üçün bütün ardıcıllığı istənilən qədər təkrar işlətmək olar.

### Variant 1 — pgAdmin 4 (qrafik interfeys)

1. pgAdmin-də `Databases` üzərində sağ klik → **Create → Database…** → ad: `course_registration` → **Save**.
2. `course_registration` bazasını seçin → **Tools → Query Tool**.
3. **Open File** düyməsi ilə `schema.sql` faylını açın → **Execute (F5)**.
4. Eyni qayda ilə `data.sql`, sonra `queries.sql` faylını açıb işlədin.
   pgAdmin bütün fayl işlədiləndə **Data Output** panelində yalnız sonuncu sorğunun nəticəsini göstərir.
   Hər sorğunun nəticəsini ayrıca görmək üçün həmin sorğunu siçanla seçin (highlight) və **F5** basın —
   yalnız seçilmiş hissə işlədilir.

### Variant 2 — psql (komanda sətri)

```bash
createdb -U postgres course_registration
psql -U postgres -d course_registration -f schema.sql
psql -U postgres -d course_registration -f data.sql
psql -U postgres -d course_registration -f queries.sql
```

> Windows-da `SQL Shell (psql)` istifadə edirsinizsə, Azərbaycan hərflərinin düzgün oxunması üçün əvvəlcə
> `\encoding UTF8` yazın, sonra faylları `\i 'C:/yol/schema.sql'` əmri ilə işlədin.

### MySQL 8 ilə (alternativ)

```sql
CREATE DATABASE course_registration CHARACTER SET utf8mb4;
USE course_registration;
-- sonra schema.sql, data.sql, queries.sql fayllarını bu ardıcıllıqla işlədin
```

## Nümunə məlumatların xülasəsi

| Cədvəl | Sətir sayı |
|---|---|
| departments | 5 |
| semesters | 2 (Yaz 2026, Payız 2026) |
| students | 17 |
| student_phones | 21 |
| instructors | 7 |
| courses | 11 |
| enrollments | 56 |

Sorğuları maraqlı etmək üçün məlumatlarda bunlar var:

- `CS350` kursuna heç kim yazılmayıb (Q6-da 0 göstərilir);
- `S117` tələbəsi heç bir kursa yazılmayıb;
- S101, S103, S105 və S108 Payız 2026-da 3-dən çox kurs götürüb (Q8);
- S102 `MATH201` kursunu Yaz 2026-da keçə bilməyib və Payız 2026-da yenidən götürüb;
- `PHYS101` kursunun cəmi 2 tələbəsi var, ona görə Q7-də (HAVING ≥ 3) göstərilmir.

## Sorğular (queries.sql)

| № | Mövzu |
|---|---|
| Q1 | Tələbələri ada görə sıralama (ORDER BY) |
| Q2 | Krediti ≥ 4 olan kurslar (WHERE) |
| Q3 | Adı verilmiş hərflə başlayan tələbələr (LIKE) |
| Q4 | Qeydiyyatlar tələbə, kurs, semestr və qiymətlə (JOIN) |
| Q5 | Kurslar müəllim və fakültə adı ilə (JOIN) |
| Q6 | Hər kursdakı tələbə sayı, 0 daxil olmaqla (LEFT JOIN + GROUP BY) |
| Q7 | Ən azı 3 tələbəsi olan kursların orta qiyməti (HAVING) |
| Q8 | Payız 2026-da 3-dən çox kurs götürən tələbələr |
| Q9 | Orta qiyməti ümumi ortadan yüksək olan tələbələr (alt sorğu) |
| Q10 | Payız 2026-da hər tələbənin ümumi krediti (çoxdan aza) |
| Q11 | UPDATE — səhv daxil edilmiş qiymətin düzəldilməsi |
| Q12 | DELETE — tələbənin kursdan çıxması |

Q11 və Q12 məlumatı dəyişdirir. Bazanı ilkin vəziyyətə qaytarmaq üçün `schema.sql` və `data.sql` fayllarını yenidən işlədin.
