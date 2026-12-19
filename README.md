# Kurs qeydiyyatı verilənlər bazası

**Tələbə:** Firuzə Əskərova  
**Tələbə ID:** M2026200624  
**DBMS:** PostgreSQL 15+

## Layihə
Universitet tələbələrinin semestr üzrə kurs qeydiyyatını 3NF-də qurulmuş relyasiyalı sxemdə idarə edir. Nümunə şəxslər və e-poçt ünvanları uydurmadır.

## Başlama qaydası
Boş PostgreSQL verilənlər bazasında faylları bu ardıcıllıqla icra edin:

1. `schema.sql` — cədvəlləri və məhdudiyyətləri yaradır.
2. `data.sql` — nümunə məlumatları daxil edir.
3. `queries.sql` — Q1–Q12 sorğularını göstərir.

Məsələn, `psql` ilə:

```bash
createdb kurs_qeydiyyati
psql -d kurs_qeydiyyati -f schema.sql
psql -d kurs_qeydiyyati -f data.sql
psql -d kurs_qeydiyyati -f queries.sql
```

`queries.sql` faylının sonundakı Q11 və Q12 qiyməti yeniləyir və bir qeydiyyatı silir. Nəticələri təkrar yoxlamaq istəsəniz, `schema.sql` və `data.sql` fayllarını yenidən icra edib verilənlər bazasını ilkin vəziyyətə qaytarın.

## Fayllar

| Fayl | Məzmun |
|---|---|
| `normalization.pdf` | Anomaliyalar və 1NF, 2NF, 3NF mərhələləri |
| `normalization.md` | PDF-in redaktə edilə bilən mənbə mətni |
| `er_diagram.png` | Cədvəllər, açarlar və əlaqə kardinallığı |
| `schema.sql` | PostgreSQL cədvəlləri, PK/FK və məhdudiyyətlər |
| `data.sql` | 4 fakültə, 6 müəllim, 15 tələbə, 11 kurs, 40 qeydiyyat |
| `queries.sql` | Q1–Q12: SELECT, JOIN, GROUP BY, alt sorğu, UPDATE, DELETE |

Nümunələrdə tələbəsi olmayan `ECON305` kursu və kursa yazılmamış `S115` tələbəsi var.

## Yoxlama`r`nSQL faylları 19.12.2026 tarixində PGlite PostgreSQL mühərrikində yoxlanıb: schema iki dəfə uğurla icra olundu; 4 fakültə, 6 müəllim, 15 tələbə, 11 kurs və 40 qeydiyyat daxil oldu. Q1–Q10 nəticə qaytardı, Q11 bir sətri yenilədi, Q12 bir sətri sildi.`r`n`r`n## Git tarixçəsi
Tapşırığın qiymətləndirmə meyarı ən azı 6 mənalı commit-i 3 ayrı gündə tələb edir. Hazırkı tarixçədə commit-lər 17 və 19 dekabr 2026-da var. Üçüncü günü tamamlamaq üçün son tarixdən əvvəl başqa gündə real dəyişiklik edib commit edin; tarixləri geriyə dönük dəyişdirməyin.

## Təqdimat
Repozitoriya public-dır: https://github.com/firuzaaskerova/sql-course-registration. Blackboard-da bu repozitoriyanın linkini təqdim edin.



