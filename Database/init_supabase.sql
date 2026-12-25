CREATE TABLE IF NOT EXISTS "__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL,
    CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId")
);

START TRANSACTION;


DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "AuditLogs" (
        "Id" uuid NOT NULL,
        "UserId" uuid,
        "HttpMethod" text NOT NULL,
        "Endpoint" text NOT NULL,
        "Timestamp" timestamp with time zone NOT NULL,
        "Details" text,
        CONSTRAINT "PK_AuditLogs" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Catalogs" (
        "Id" uuid NOT NULL,
        "Name" character varying(255) NOT NULL,
        "DesVI" text,
        "DesEN" text,
        CONSTRAINT "PK_Catalogs" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Permissions" (
        "Id" uuid NOT NULL,
        "Name" text NOT NULL,
        "Description" text,
        CONSTRAINT "PK_Permissions" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Plans" (
        "Id" uuid NOT NULL,
        "TitleVI" character varying(255) NOT NULL,
        "TitleEN" character varying(255) NOT NULL,
        "DesVI" text,
        "DesEN" text,
        "Price" numeric(10,2) NOT NULL,
        "TrialPeriodDays" integer NOT NULL DEFAULT 30,
        CONSTRAINT "PK_Plans" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Roles" (
        "RoleId" uuid NOT NULL,
        "RoleName" text NOT NULL,
        "Description" text,
        CONSTRAINT "PK_Roles" PRIMARY KEY ("RoleId")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Users" (
        "Id" uuid NOT NULL,
        "FullName" character varying(50),
        "Email" character varying(50) NOT NULL,
        "Password" text NOT NULL,
        "Phone" character varying(12),
        "Image" text,
        "Des" text,
        "IsVerified" boolean NOT NULL,
        "VerificationToken" text,
        "VerificationTokenExpiry" timestamp with time zone,
        created_ad date NOT NULL,
        CONSTRAINT "PK_Users" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Courses" (
        "Id" uuid NOT NULL,
        "CatalogId" uuid,
        "TitleVI" character varying(255) NOT NULL,
        "TitleEN" character varying(255) NOT NULL,
        "DesVI" text,
        "DesEN" text,
        "CountDay" integer NOT NULL,
        price numeric(10,2) NOT NULL,
        "Mode" text,
        "Img" text NOT NULL,
        "Num" integer NOT NULL,
        CONSTRAINT "PK_Courses" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Courses_Catalogs_CatalogId" FOREIGN KEY ("CatalogId") REFERENCES "Catalogs" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "RolePermissions" (
        "RoleId" uuid NOT NULL,
        "PermissionId" uuid NOT NULL,
        "IsGranted" boolean NOT NULL,
        CONSTRAINT "PK_RolePermissions" PRIMARY KEY ("RoleId", "PermissionId"),
        CONSTRAINT "FK_RolePermissions_Permissions_PermissionId" FOREIGN KEY ("PermissionId") REFERENCES "Permissions" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_RolePermissions_Roles_RoleId" FOREIGN KEY ("RoleId") REFERENCES "Roles" ("RoleId") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Topics" (
        "Id" uuid NOT NULL,
        "Name" character varying(100) NOT NULL,
        "WordCount" integer NOT NULL,
        "ImageUrl" text NOT NULL,
        "Des" text,
        "UsersCreated_id" uuid,
        CONSTRAINT "PK_Topics" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Topics_Users_UsersCreated_id" FOREIGN KEY ("UsersCreated_id") REFERENCES "Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "User_plans" (
        "Id" uuid NOT NULL,
        "User_id" uuid NOT NULL,
        "Plan_id" uuid NOT NULL,
        "Start_date" date NOT NULL,
        "End_date" date,
        created_ad date NOT NULL,
        "Status" text NOT NULL DEFAULT 'ACTIVE',
        CONSTRAINT "PK_User_plans" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_User_plans_Plans_Plan_id" FOREIGN KEY ("Plan_id") REFERENCES "Plans" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_User_plans_Users_User_id" FOREIGN KEY ("User_id") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "UserPermissions" (
        "UserId" uuid NOT NULL,
        "PermissionId" uuid NOT NULL,
        "IsGranted" boolean NOT NULL,
        CONSTRAINT "PK_UserPermissions" PRIMARY KEY ("UserId", "PermissionId"),
        CONSTRAINT "FK_UserPermissions_Permissions_PermissionId" FOREIGN KEY ("PermissionId") REFERENCES "Permissions" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_UserPermissions_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "UserRoles" (
        "UserId" uuid NOT NULL,
        "RoleId" uuid NOT NULL,
        CONSTRAINT "PK_UserRoles" PRIMARY KEY ("UserId", "RoleId"),
        CONSTRAINT "FK_UserRoles_Roles_RoleId" FOREIGN KEY ("RoleId") REFERENCES "Roles" ("RoleId") ON DELETE CASCADE,
        CONSTRAINT "FK_UserRoles_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Carts" (
        "Id" uuid NOT NULL,
        "Users_id" uuid NOT NULL,
        "Course_id" uuid NOT NULL,
        CONSTRAINT "PK_Carts" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Carts_Courses_Course_id" FOREIGN KEY ("Course_id") REFERENCES "Courses" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_Carts_Users_Users_id" FOREIGN KEY ("Users_id") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "CourseOff" (
        "Id" uuid NOT NULL,
        course_id uuid NOT NULL,
        "Time" text NOT NULL,
        "Schedule" text NOT NULL,
        "Date" date NOT NULL,
        "Status" boolean NOT NULL,
        CONSTRAINT "PK_CourseOff" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_CourseOff_Courses_course_id" FOREIGN KEY (course_id) REFERENCES "Courses" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "CourseTeachers" (
        "Id" uuid NOT NULL,
        "CourseId" uuid NOT NULL,
        "TeacherId" uuid NOT NULL,
        CONSTRAINT "PK_CourseTeachers" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_CourseTeachers_Courses_CourseId" FOREIGN KEY ("CourseId") REFERENCES "Courses" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_CourseTeachers_Users_TeacherId" FOREIGN KEY ("TeacherId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Enrollments" (
        "Id" uuid NOT NULL,
        "Student_id" uuid NOT NULL,
        "Courses_id" uuid NOT NULL,
        "Start_date" date NOT NULL,
        "End_date" date,
        created_ad date NOT NULL,
        CONSTRAINT "PK_Enrollments" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Enrollments_Courses_Courses_id" FOREIGN KEY ("Courses_id") REFERENCES "Courses" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_Enrollments_Users_Student_id" FOREIGN KEY ("Student_id") REFERENCES "Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Reviews" (
        "Id" uuid NOT NULL,
        "UserId" uuid NOT NULL,
        "CourseId" uuid NOT NULL,
        "Content" text NOT NULL,
        "Star" integer,
        CONSTRAINT "PK_Reviews" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Reviews_Courses_CourseId" FOREIGN KEY ("CourseId") REFERENCES "Courses" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Reviews_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Schedules" (
        "Id" uuid NOT NULL,
        "StudentId" uuid NOT NULL,
        "Courses_id" uuid NOT NULL,
        "DayOfWeek" text NOT NULL,
        "TimeLearn" text NOT NULL,
        "Start_date" date NOT NULL,
        "End_date" date,
        "CreatedAt" timestamp with time zone NOT NULL,
        CONSTRAINT "PK_Schedules" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Schedules_Courses_Courses_id" FOREIGN KEY ("Courses_id") REFERENCES "Courses" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_Schedules_Users_StudentId" FOREIGN KEY ("StudentId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Scores" (
        "Id" uuid NOT NULL,
        "Student_id" uuid NOT NULL,
        "Courses_id" uuid NOT NULL,
        "Test_name" character varying(255),
        "Score" numeric(10,2),
        "Date_taken" date NOT NULL,
        CONSTRAINT "PK_Scores" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Scores_Courses_Courses_id" FOREIGN KEY ("Courses_id") REFERENCES "Courses" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_Scores_Users_Student_id" FOREIGN KEY ("Student_id") REFERENCES "Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Sections" (
        "Id" uuid NOT NULL,
        "TitleVI" text NOT NULL,
        "TitleEN" text NOT NULL,
        "DesVI" text,
        "DesEN" text,
        "Courses_id" uuid NOT NULL,
        "Position" integer NOT NULL,
        CONSTRAINT "PK_Sections" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Sections_Courses_Courses_id" FOREIGN KEY ("Courses_id") REFERENCES "Courses" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "TopicsUsers" (
        "TopicsId" uuid NOT NULL,
        "UsersId" uuid NOT NULL,
        CONSTRAINT "PK_TopicsUsers" PRIMARY KEY ("TopicsId", "UsersId"),
        CONSTRAINT "FK_TopicsUsers_Topics_TopicsId" FOREIGN KEY ("TopicsId") REFERENCES "Topics" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_TopicsUsers_Users_UsersId" FOREIGN KEY ("UsersId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "UserTopics" (
        "Id" uuid NOT NULL,
        "UsersId" uuid NOT NULL,
        "TopicsId" uuid NOT NULL,
        "IsComplete" boolean NOT NULL DEFAULT FALSE,
        CONSTRAINT "PK_UserTopics" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_UserTopics_Topics_TopicsId" FOREIGN KEY ("TopicsId") REFERENCES "Topics" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_UserTopics_Users_UsersId" FOREIGN KEY ("UsersId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Vocabularys" (
        "Id" uuid NOT NULL,
        "Topics_id" uuid NOT NULL,
        "Word" character varying(100) NOT NULL,
        "WordType" character varying(50) NOT NULL,
        "Phonetic" character varying(100) NOT NULL,
        "DefVi" text NOT NULL,
        "ExampleEn" text NOT NULL,
        "ExampleVn" text NOT NULL,
        "Img" text NOT NULL,
        "AudioUrl" text NOT NULL,
        "Level" integer NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "UsersId" uuid,
        CONSTRAINT "PK_Vocabularys" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Vocabularys_Topics_Topics_id" FOREIGN KEY ("Topics_id") REFERENCES "Topics" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Vocabularys_Users_UsersId" FOREIGN KEY ("UsersId") REFERENCES "Users" ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Lessons" (
        "Id" uuid NOT NULL,
        "Section_id" uuid NOT NULL,
        "TitleVI" text NOT NULL,
        "TitleEN" text NOT NULL,
        "DesVI" text,
        "DesEN" text,
        "Video_url" text,
        "Completed" boolean DEFAULT FALSE,
        "Position" integer NOT NULL DEFAULT 0,
        CONSTRAINT "PK_Lessons" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Lessons_Sections_Section_id" FOREIGN KEY ("Section_id") REFERENCES "Sections" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "UserVocabularys" (
        "Student_id" uuid NOT NULL,
        "VocabularyId" uuid NOT NULL,
        "Id" uuid NOT NULL,
        "TopicId" uuid,
        "IsActive" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_UserVocabularys" PRIMARY KEY ("Student_id", "VocabularyId"),
        CONSTRAINT "FK_UserVocabularys_Topics_TopicId" FOREIGN KEY ("TopicId") REFERENCES "Topics" ("Id"),
        CONSTRAINT "FK_UserVocabularys_Users_Student_id" FOREIGN KEY ("Student_id") REFERENCES "Users" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_UserVocabularys_Vocabularys_VocabularyId" FOREIGN KEY ("VocabularyId") REFERENCES "Vocabularys" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Comments" (
        "Id" uuid NOT NULL,
        "Lesson_id" uuid NOT NULL,
        "User_id" uuid NOT NULL,
        "Text" text NOT NULL,
        "Likes" integer NOT NULL DEFAULT 0,
        "DisLikes" integer NOT NULL DEFAULT 0,
        "Parent_id" uuid,
        CONSTRAINT "PK_Comments" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Comments_Comments_Parent_id" FOREIGN KEY ("Parent_id") REFERENCES "Comments" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Comments_Lessons_Lesson_id" FOREIGN KEY ("Lesson_id") REFERENCES "Lessons" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Comments_Users_User_id" FOREIGN KEY ("User_id") REFERENCES "Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "Lesson_notes" (
        "Id" uuid NOT NULL,
        "Lesson_id" uuid NOT NULL,
        "User_id" uuid NOT NULL,
        "Text" text NOT NULL,
        "Video_time" interval NOT NULL,
        created_ad date NOT NULL,
        CONSTRAINT "PK_Lesson_notes" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Lesson_notes_Lessons_Lesson_id" FOREIGN KEY ("Lesson_id") REFERENCES "Lessons" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Lesson_notes_Users_User_id" FOREIGN KEY ("User_id") REFERENCES "Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE TABLE "UserLessons" (
        "Id" uuid NOT NULL,
        "Student_id" uuid NOT NULL,
        "LessonsId" uuid NOT NULL,
        "IsComplete" boolean NOT NULL DEFAULT TRUE,
        CONSTRAINT "PK_UserLessons" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_UserLessons_Lessons_LessonsId" FOREIGN KEY ("LessonsId") REFERENCES "Lessons" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_UserLessons_Users_Student_id" FOREIGN KEY ("Student_id") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Carts_Course_id" ON "Carts" ("Course_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Carts_Users_id" ON "Carts" ("Users_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Comments_Lesson_id" ON "Comments" ("Lesson_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Comments_Parent_id" ON "Comments" ("Parent_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Comments_User_id" ON "Comments" ("User_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE UNIQUE INDEX "IX_CourseOff_course_id" ON "CourseOff" (course_id);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Courses_CatalogId" ON "Courses" ("CatalogId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_CourseTeachers_CourseId" ON "CourseTeachers" ("CourseId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_CourseTeachers_TeacherId" ON "CourseTeachers" ("TeacherId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Enrollments_Courses_id" ON "Enrollments" ("Courses_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Enrollments_Student_id" ON "Enrollments" ("Student_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Lesson_notes_Lesson_id" ON "Lesson_notes" ("Lesson_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Lesson_notes_User_id" ON "Lesson_notes" ("User_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Lessons_Section_id" ON "Lessons" ("Section_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Reviews_CourseId" ON "Reviews" ("CourseId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Reviews_UserId" ON "Reviews" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_RolePermissions_PermissionId" ON "RolePermissions" ("PermissionId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE UNIQUE INDEX "IX_Roles_RoleName" ON "Roles" ("RoleName");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Schedules_Courses_id" ON "Schedules" ("Courses_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Schedules_StudentId" ON "Schedules" ("StudentId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Scores_Courses_id" ON "Scores" ("Courses_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Scores_Student_id" ON "Scores" ("Student_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Sections_Courses_id" ON "Sections" ("Courses_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Topics_UsersCreated_id" ON "Topics" ("UsersCreated_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_TopicsUsers_UsersId" ON "TopicsUsers" ("UsersId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_User_plans_Plan_id" ON "User_plans" ("Plan_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_User_plans_User_id" ON "User_plans" ("User_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_UserLessons_LessonsId" ON "UserLessons" ("LessonsId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_UserLessons_Student_id" ON "UserLessons" ("Student_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_UserPermissions_PermissionId" ON "UserPermissions" ("PermissionId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_UserRoles_RoleId" ON "UserRoles" ("RoleId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE UNIQUE INDEX "IX_Users_FullName" ON "Users" ("FullName");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_UserTopics_TopicsId" ON "UserTopics" ("TopicsId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_UserTopics_UsersId" ON "UserTopics" ("UsersId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_UserVocabularys_TopicId" ON "UserVocabularys" ("TopicId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_UserVocabularys_VocabularyId" ON "UserVocabularys" ("VocabularyId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Vocabularys_Topics_id" ON "Vocabularys" ("Topics_id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    CREATE INDEX "IX_Vocabularys_UsersId" ON "Vocabularys" ("UsersId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN

    DO $$
    DECLARE r record;
    BEGIN
        FOR r IN SELECT tablename FROM pg_tables WHERE schemaname = 'public' LOOP
            EXECUTE format('ALTER TABLE public.%I ENABLE ROW LEVEL SECURITY', r.tablename);
        END LOOP;
    END $$;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261225031214_InitPostgres') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261225031214_InitPostgres', '8.0.11');
    END IF;
END $EF$;
COMMIT;

