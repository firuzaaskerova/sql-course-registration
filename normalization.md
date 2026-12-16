# Kurs qeydiyyatı verilənlər bazası
## Normallaşdırma izahı
Fərdi SQL layihəsi | PostgreSQL 15+

## 1. İlkin cədvəl və açar
Qeydiyyat ofisinin ilkin cədvəlində tələbə, telefonlar, kurs, fakültə, müəllim, semestr və qiymət eyni sətirdə saxlanır. Bir tələbə bir neçə kurs götürə, kursu başqa semestrdə yenidən seçə bilər. Buna görə ilkin qeydiyyat sətrinin namizəd açarı **(StudentID, CourseCode, Semester, AcademicYear)** olur.

## 2. İlkin dizayndakı anomaliyalar
- **Daxiletmə:** hələ tələbəsi olmayan ECON305 kursunu ilkin cədvələ daxil etmək mümkün deyil: tələbə qeydiyyatı olmayan sətir yarada bilmirik.
- **Yeniləmə:** S101-in e-poçtu CS101 və MATH201 qeydiyyat sətirlərində təkrarlanır. E-poçt dəyişəndə yalnız bir sətri yeniləsək, eyni tələbə üçün uyğunsuz ünvanlar qalar. Fakültənin binası da ona aid bütün kurs sətirlərində təkrarlandığı üçün köç zamanı eyni risk yaranır.
- **Silmə:** ilkin nümunədə ECON110 kursu yalnız Leyla Hüseynovanın sətrində görünür. Leylanın həmin qeydiyyatını silsək, kursun adı, krediti, fakültəsi və müəllimi barədə yeganə məlumat da itər.

## 3. Birinci normal forma (1NF)
`Phones` sahəsində birdən çox telefon bir xanada vergüllə saxlanırdı; bu, atomik dəyər qaydasını pozur. Telefonları ayrıca cədvələ çıxarıb hər telefon üçün bir sətir yaradırıq. Qeydiyyat cədvəlində qalan atributlar hələ təkrarlana bilər; 1NF-də bu mərhələdə onları ayırmırıq.

### StudentPhones
- **Sütunlar:** `StudentID`, `Phone`
- **PK:** (`StudentID`, `Phone`)
- **Məna:** hər telefon bir sətirdə saxlanır; bir tələbənin birdən çox nömrəsi ola bilər.

### Registration_1NF
- **Sütunlar:** `StudentID`, `CourseCode`, `Semester`, `AcademicYear`, `StudentName`, `Email`, `CourseTitle`, `Credits`, `DeptName`, `DeptBuilding`, `InstructorName`, `Grade`
- **PK:** (`StudentID`, `CourseCode`, `Semester`, `AcademicYear`)
- **Məna:** hər sətir bir tələbənin müəyyən semestr və ildə bir kurs üzrə qeydiyyatını göstərir.

## 4. İkinci normal forma (2NF)
`Registration_1NF` mürəkkəb açara malikdir və bəzi sütunlar açarın yalnız bir hissəsindən asılıdır: tələbə adı və e-poçt `StudentID`-dən, kurs adı, kredit, fakültə və müəllim isə `CourseCode`-dan asılıdır. Bu qismən asılılıqları ayrıca cədvəllərə çıxarıb `Grade`-i yalnız tam qeydiyyat açarında saxlayırıq. Telefon cədvəli dəyişmədən qalır.

### Students
- **Sütunlar:** `StudentID`, `FullName`, `Email`
- **PK:** `StudentID`

### Courses_2NF
- **Sütunlar:** `CourseCode`, `CourseTitle`, `Credits`, `DeptName`, `DeptBuilding`, `InstructorName`
- **PK:** `CourseCode`
- **Məna:** bu mərhələdə kurs məlumatları təkrar qeydiyyat sətirlərindən ayrılır; fakültə və müəllim məlumatlarının tranzitiv asılılığı hələ qalır.

### StudentPhones
- **Sütunlar:** `StudentID`, `Phone`
- **PK:** (`StudentID`, `Phone`)

### Enrollments
- **Sütunlar:** `StudentID`, `CourseCode`, `Semester`, `AcademicYear`, `Grade`
- **PK:** (`StudentID`, `CourseCode`, `Semester`, `AcademicYear`)

## 5. Üçüncü normal forma (3NF)
`Courses_2NF` daxilində fakültə binası kurs kodundan deyil, fakültədən asılıdır: `CourseCode → DeptName → DeptBuilding`. Müəllim adı da müəllim cədvəlində saxlanmalıdır, çünki müəllim fakültəyə bağlıdır və bir neçə kursu tədris edə bilər. Fakültələri və müəllimləri ayrıca cədvəllərə çıxarıb kurslarda xarici açar saxlayırıq; beləliklə təkrarlanan və tranzitiv asılılıqlar aradan qalxır.

### Departments
- **Sütunlar:** `DepartmentID`, `DepartmentName`, `Building`
- **PK:** `DepartmentID`; **UNIQUE:** `DepartmentName`

### Instructors
- **Sütunlar:** `InstructorID`, `FullName`, `DepartmentID`
- **PK:** `InstructorID`; **FK:** `DepartmentID → Departments.DepartmentID`

### Students
- **Sütunlar:** `StudentID`, `FullName`, `Email`
- **PK:** `StudentID`; **UNIQUE:** `Email`

### StudentPhones
- **Sütunlar:** `StudentID`, `Phone`
- **PK:** (`StudentID`, `Phone`); **FK:** `StudentID → Students.StudentID`

### Courses
- **Sütunlar:** `CourseCode`, `CourseTitle`, `Credits`, `DepartmentID`, `InstructorID`
- **PK:** `CourseCode`; **FK:** `DepartmentID → Departments.DepartmentID`; `InstructorID → Instructors.InstructorID`

### Enrollments
- **Sütunlar:** `StudentID`, `CourseCode`, `Semester`, `AcademicYear`, `Grade`
- **PK:** (`StudentID`, `CourseCode`, `Semester`, `AcademicYear`); **FK:** `StudentID → Students.StudentID`; `CourseCode → Courses.CourseCode`
- **Məna:** semestr və il açara daxildir ki, tələbə eyni kursu başqa semestrdə yenidən götürə bilsin. Eyni semestrdə eyni kursa təkrar qeydiyyat isə kompozit açarla bloklanır.

## 6. Əlaqələr və məhdudiyyətlər
- Bir fakültənin çox müəllimi və çox kursu ola bilər: `Departments 1:N Instructors`, `Departments 1:N Courses`.
- Bir müəllim bir neçə kurs tədris edə bilər: `Instructors 1:N Courses`.
- Bir tələbənin çox telefon nömrəsi və çox qeydiyyatı ola bilər: `Students 1:N StudentPhones`, `Students 1:N Enrollments`.
- Tələbə və kurs əlaqəsi `Enrollments` vasitəsilə çox-çoxdur: `Students N:M Courses`.
- `schema.sql` faylında bütün cədvəllər üçün PK/FK, e-poçt və fakültə adı üçün UNIQUE, NOT NULL və kredit/qiymət üçün CHECK məhdudiyyətləri verilib.

## Sxemin uyğunluğu
Bu izahın son 3NF cədvəlləri `schema.sql` və `er_diagram.png` ilə uyğunlaşdırılıb. Nümunə məlumatlarda tələbəsi olmayan `ECON305` kursu və kursa yazılmamış `S115` tələbəsi də var.



