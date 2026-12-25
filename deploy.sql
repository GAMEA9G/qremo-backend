PRAGMA foreign_keys = OFF;

DROP TABLE IF EXISTS "UserTopicProgress";
DROP TABLE IF EXISTS "UserChapterProgress";

DROP TABLE IF EXISTS "_QandAToTopic";

DROP TABLE IF EXISTS "QandA";
DROP TABLE IF EXISTS "QuestionGroup";
DROP TABLE IF EXISTS "SubTopic";
DROP TABLE IF EXISTS "Topic";

DROP TABLE IF EXISTS "QandA_quiz";
DROP TABLE IF EXISTS "Quiz";
DROP TABLE IF EXISTS "Notes";

DROP TABLE IF EXISTS "Chapter";
DROP TABLE IF EXISTS "Subjects";
DROP TABLE IF EXISTS "User";
DROP TABLE IF EXISTS "Syllabus";

DROP TABLE IF EXISTS "_prisma_migrations";

PRAGMA foreign_keys = ON;
-- CreateTable
CREATE TABLE "User" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "email" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "syllabusId" INTEGER,
    CONSTRAINT "User_syllabusId_fkey" FOREIGN KEY ("syllabusId") REFERENCES "Syllabus" ("id") ON DELETE SET NULL ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Syllabus" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "name" TEXT NOT NULL
);

-- CreateTable
CREATE TABLE "Subjects" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "name" TEXT NOT NULL,
    "SyllabusId" INTEGER NOT NULL,
    "icon" TEXT,
    "Position" INTEGER NOT NULL,
    CONSTRAINT "Subjects_SyllabusId_fkey" FOREIGN KEY ("SyllabusId") REFERENCES "Syllabus" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Chapter" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "name" TEXT NOT NULL,
    "SubjectId" INTEGER NOT NULL,
    "position" INTEGER NOT NULL,
    CONSTRAINT "Chapter_SubjectId_fkey" FOREIGN KEY ("SubjectId") REFERENCES "Subjects" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Notes" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "name" TEXT NOT NULL,
    "link" TEXT NOT NULL,
    "Author" TEXT NOT NULL,
    "Date" DATETIME NOT NULL,
    "ChapterId" INTEGER NOT NULL,
    CONSTRAINT "Notes_ChapterId_fkey" FOREIGN KEY ("ChapterId") REFERENCES "Chapter" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Quiz" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "name" TEXT NOT NULL,
    "ChapterId" INTEGER NOT NULL,
    CONSTRAINT "Quiz_ChapterId_fkey" FOREIGN KEY ("ChapterId") REFERENCES "Chapter" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "QandA_quiz" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Question" TEXT NOT NULL,
    "Option1" TEXT NOT NULL,
    "Option2" TEXT NOT NULL,
    "Option3" TEXT NOT NULL,
    "Option4" TEXT NOT NULL,
    "Answer" TEXT NOT NULL,
    "QuizId" INTEGER NOT NULL,
    CONSTRAINT "QandA_quiz_QuizId_fkey" FOREIGN KEY ("QuizId") REFERENCES "Quiz" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "Topic" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "name" TEXT NOT NULL,
    "ChapterId" INTEGER NOT NULL,
    "position" INTEGER NOT NULL,
    CONSTRAINT "Topic_ChapterId_fkey" FOREIGN KEY ("ChapterId") REFERENCES "Chapter" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "SubTopic" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "name" TEXT NOT NULL,
    "TopicId" INTEGER NOT NULL,
    "position" INTEGER NOT NULL,
    CONSTRAINT "SubTopic_TopicId_fkey" FOREIGN KEY ("TopicId") REFERENCES "Topic" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "QuestionGroup" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "name" TEXT NOT NULL,
    "SubTopicId" INTEGER NOT NULL,
    "position" INTEGER NOT NULL,
    CONSTRAINT "QuestionGroup_SubTopicId_fkey" FOREIGN KEY ("SubTopicId") REFERENCES "SubTopic" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "QandA" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "Question" TEXT NOT NULL,
    "Option1" TEXT NOT NULL,
    "Option2" TEXT NOT NULL,
    "Option3" TEXT NOT NULL,
    "Option4" TEXT NOT NULL,
    "Option5" TEXT,
    "QuestionGroupId" INTEGER NOT NULL,
    "OriginalSolution" TEXT NOT NULL,
    "EnhancedSolution" TEXT,
    "QuestionImages" TEXT,
    "EquationsUsed" TEXT,
    "SimulationLink" TEXT,
    "NotesLinks" TEXT,
    "NoteJson" TEXT,
    "Tree" TEXT,
    "CurrentNode" TEXT,
    "isNumerical" INTEGER NOT NULL,
    "difficultyLevel" REAL NOT NULL,
    "avg_time_required" REAL NOT NULL,
    "isLearnType" INTEGER NOT NULL,
    "CommonMistakes" TEXT NOT NULL,
    "Answer" TEXT NOT NULL,
    CONSTRAINT "QandA_QuestionGroupId_fkey" FOREIGN KEY ("QuestionGroupId") REFERENCES "QuestionGroup" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "UserChapterProgress" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "userId" TEXT NOT NULL,
    "chapterId" INTEGER NOT NULL,
    "scorePercent" REAL,
    "progressPercent" REAL,
    "completed" BOOLEAN NOT NULL DEFAULT false,
    "lastStudiedAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "UserChapterProgress_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User" ("id") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "UserChapterProgress_chapterId_fkey" FOREIGN KEY ("chapterId") REFERENCES "Chapter" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "UserTopicProgress" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "userId" TEXT NOT NULL,
    "TopicId" INTEGER NOT NULL,
    "scorePercent" REAL,
    "progressPercent" REAL,
    "completed" BOOLEAN NOT NULL DEFAULT false,
    "lastStudiedAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "UserTopicProgress_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User" ("id") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "UserTopicProgress_TopicId_fkey" FOREIGN KEY ("TopicId") REFERENCES "Topic" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "_QandAToTopic" (
    "A" INTEGER NOT NULL,
    "B" INTEGER NOT NULL,
    CONSTRAINT "_QandAToTopic_A_fkey" FOREIGN KEY ("A") REFERENCES "QandA" ("id") ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT "_QandAToTopic_B_fkey" FOREIGN KEY ("B") REFERENCES "Topic" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Syllabus_name_key" ON "Syllabus"("name");

-- CreateIndex
CREATE INDEX "QuestionGroup_SubTopicId_position_idx" ON "QuestionGroup"("SubTopicId", "position");

-- CreateIndex
CREATE UNIQUE INDEX "QuestionGroup_SubTopicId_name_key" ON "QuestionGroup"("SubTopicId", "name");

-- CreateIndex
CREATE INDEX "QandA_QuestionGroupId_idx" ON "QandA"("QuestionGroupId");

-- CreateIndex
CREATE UNIQUE INDEX "UserChapterProgress_userId_chapterId_key" ON "UserChapterProgress"("userId", "chapterId");

-- CreateIndex
CREATE UNIQUE INDEX "UserTopicProgress_userId_TopicId_key" ON "UserTopicProgress"("userId", "TopicId");

-- CreateIndex
CREATE UNIQUE INDEX "_QandAToTopic_AB_unique" ON "_QandAToTopic"("A", "B");

-- CreateIndex
CREATE INDEX "_QandAToTopic_B_index" ON "_QandAToTopic"("B");
