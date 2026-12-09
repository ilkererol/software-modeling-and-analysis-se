CREATE DATABASE DuolingoDB
USE DuolingoDB

CREATE TABLE Users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    streak_count INT DEFAULT 0,
    total_xp INT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE()
);

CREATE TABLE Courses (
    course_id INT IDENTITY(1,1) PRIMARY KEY,
    target_language VARCHAR(50) NOT NULL,
    source_language VARCHAR(50) NOT NULL,
    difficulty_level VARCHAR(10),
    is_active BIT DEFAULT 1
);

CREATE TABLE User_Courses (
    enrollment_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL,
    course_id INT NOT NULL,
    course_xp INT DEFAULT 0,
    last_accessed DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Lessons (
    lesson_id INT IDENTITY(1,1) PRIMARY KEY,
    course_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    unit_number INT NOT NULL,
    order_index INT NOT NULL,
    xp_reward INT DEFAULT 10,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Exercises (
    exercise_id INT IDENTITY(1,1) PRIMARY KEY,
    lesson_id INT NOT NULL,
    exercise_type VARCHAR(30) NOT NULL,
    question_text TEXT NOT NULL,
    correct_answer TEXT NOT NULL,
    FOREIGN KEY (lesson_id) REFERENCES Lessons(lesson_id)
);

CREATE TABLE User_Progress (
    progress_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL,
    lesson_id INT NOT NULL,
    score_percentage DECIMAL(5,2),
    completed_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (lesson_id) REFERENCES Lessons(lesson_id)
);

CREATE TABLE Achievements (
    achievement_id INT IDENTITY(1,1) PRIMARY KEY,
    badge_name VARCHAR(50) NOT NULL,
    tier_level INT DEFAULT 1
);

CREATE TABLE User_Achievements (
    user_achievement_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL,
    achievement_id INT NOT NULL,
    unlocked_at DATETIME DEFAULT GETDATE(),
    completed_at DATETIME NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (achievement_id) REFERENCES Achievements(achievement_id)
);

INSERT INTO Users (username, email, password, streak_count, total_xp, created_at) VALUES
('maria_ivanova', 'maria.ivanova@example.com', 'hash_pw_01', 45, 0, '2026-08-20T10:00:00'),
('georgi_petrov', 'georgi.petrov@example.com', 'hash_pw_02', 5, 0, '2026-09-10T14:30:00'),
('anna_koleva', 'anna.koleva@example.com', 'hash_pw_03', 21, 0, '2026-09-25T09:15:00'),
('dimitar_stoyanov', 'dimitar.stoyanov@example.com', 'hash_pw_04', 3, 0, '2026-10-30T19:45:00'),
('elena_georgieva', 'elena.georgieva@example.com', 'hash_pw_05', 8, 0, '2026-11-02T08:20:00'),
('ivan_dimitrov', 'ivan.dimitrov@example.com', 'hash_pw_06', 12, 0, '2026-11-10T16:10:00'),
('sofia_nikolova', 'sofia.nikolova@example.com', 'hash_pw_07', 9, 0, '2026-11-15T07:05:00'),
('nikolay_todorov', 'nikolay.todorov@example.com', 'hash_pw_08', 2, 0, '2026-11-20T21:30:00'),
('viktoria_hristova', 'viktoria.hristova@example.com', 'hash_pw_09', 15, 0, '2026-11-25T11:00:00'),
('stefan_angelov', 'stefan.angelov@example.com', 'hash_pw_10',  6, 0, '2026-11-28T13:40:00'),
('radostina_popova', 'radostina.popova@example.com', 'hash_pw_11', 0, 0, '2026-11-30T18:25:00'),
('martin_kolev', 'martin.kolev@example.com', 'hash_pw_12', 1, 0, '2026-12-01T09:50:00'),
('teodora_vasileva', 'teodora.vasileva@example.com', 'hash_pw_13',  0, 0, '2026-12-03T15:15:00'),
('boris_yordanov', 'boris.yordanov@example.com', 'hash_pw_14', 0, 0, '2026-12-05T20:00:00'),
('desislava_marinova', 'desislava.marinova@example.com', 'hash_pw_15', 0, 0, '2026-12-07T12:35:00');

INSERT INTO Courses (target_language, source_language, difficulty_level, is_active) VALUES
('Spanish', 'English', 'A1', 1),
('French', 'English', 'A1', 1),
('German', 'English', 'A2', 1),
('Italian', 'English', 'A1', 1),
('Japanese', 'English', 'A1', 1),
('English', 'Bulgarian', 'B1', 1),
('Spanish', 'English', 'B1', 1),
('French', 'English', 'B2', 1),
('German', 'English', 'B1', 1),
('Korean', 'English', 'A1', 1),
('Portuguese', 'English', 'A2', 1),
('English', 'Bulgarian', 'A2', 1),
('Chinese', 'English', 'A1', 0),
('Russian', 'English', 'A2', 1),
('Dutch', 'English', 'A1', 0);

INSERT INTO Lessons (course_id, title, unit_number, order_index, xp_reward) VALUES
(1, 'Basics 1', 1, 1, 10),
(1, 'Greetings', 1, 2, 10),
(1, 'Food', 2, 3, 15),
(1, 'Family', 2, 4, 15),
(2, 'Bonjour', 1, 1, 10),
(2, 'Les nombres', 1, 2, 10),
(2, 'Au restaurant', 2, 3, 20),
(3, 'Hallo', 1, 1, 10),
(3, 'Zahlen', 1, 2, 10),
(3, 'Reisen', 2, 3, 20),
(4, 'Ciao', 1, 1, 10),
(4, 'In citta', 2, 2, 15),
(5, 'Hiragana', 1, 1, 15),
(5, 'Greetings JP', 1, 2, 15),
(6, 'Present Simple', 1, 1, 10);

INSERT INTO Exercises (lesson_id, exercise_type, question_text, correct_answer) VALUES
(1, 'translate', 'Translate to Spanish: Hello', 'Hola'),
(1, 'multiple_choice', 'Which word means "thank you"? gracias / adios / hola', 'gracias'),
(2, 'listening', 'Listen and type what you hear', 'Buenos dias'),
(2, 'fill_blank', 'Buenas ___ (good night)', 'noches'),
(3, 'match_pairs', 'Match: pan, leche, agua', 'bread, milk, water'),
(4, 'translate', 'Translate to Spanish: my mother', 'mi madre'),
(5, 'speaking', 'Say aloud: Bonjour, comment ca va?', 'Bonjour, comment ca va?'),
(5, 'translate', 'Translate to French: Good morning', 'Bonjour'),
(6, 'fill_blank', 'Un, deux, ___', 'trois'),
(7, 'multiple_choice', 'How do you ask for the menu in French?', 'La carte, s''il vous plait'),
(8, 'translate', 'Translate to German: Hello', 'Hallo'),
(9, 'listening', 'Listen and type the number', 'zwei'),
(10, 'multiple_choice', 'Where is the train station in German?', 'Wo ist der Bahnhof?'),
(11, 'translate', 'Translate to Italian: Goodbye', 'Arrivederci'),
(13, 'match_pairs', 'Match hiragana a, i, u with romaji', 'a, i, u');

INSERT INTO User_Courses (user_id, course_id, course_xp, last_accessed) VALUES
(1, 1, 0, '2026-09-03T19:40:00'),
(1, 2, 0, '2026-10-11T21:05:00'),
(2, 1, 0, '2026-09-16T12:10:00'),
(3, 3, 0, '2026-10-02T22:45:00'),
(3, 1, 0, '2026-10-20T14:00:00'),
(4, 2, 0, '2026-11-05T09:50:00'),
(5, 4, 0, '2026-11-10T17:25:00'),
(6, 5, 0, '2026-11-18T20:30:00'),
(7, 1, 0, '2026-11-22T06:45:00'),
(8, 3, 0, '2026-11-25T23:10:00'),
(9, 6, 0, '2026-12-01T13:35:00'),
(10, 2, 0, '2026-12-05T15:55:00'),
(11, 4, 0, '2026-11-30T18:30:00'),
(12, 5, 0, '2026-12-01T10:00:00'),
(13, 7, 0, '2026-12-03T15:20:00');

INSERT INTO User_Progress (user_id, lesson_id, score_percentage, completed_at) VALUES
(1, 1, 95.50, '2026-09-02T08:15:00'),
(1, 2, 88.00, '2026-09-03T19:40:00'),
(1, 5, 72.50, '2026-10-11T21:05:00'),
(2, 1, 45.00, '2026-09-15T07:30:00'),
(2, 2, 83.00, '2026-09-16T12:10:00'),
(3, 8, 91.00, '2026-10-01T18:20:00'),
(3, 9, 67.50, '2026-10-02T22:45:00'),
(3, 3, 100.00, '2026-10-20T14:00:00'),
(4, 5, 58.00, '2026-11-05T09:50:00'),
(5, 11, 79.50, '2026-11-10T17:25:00'),
(6, 13, 85.00, '2026-11-18T20:30:00'),
(7, 1, 99.00, '2026-11-22T06:45:00'),
(8, 8, 40.00, '2026-11-25T23:10:00'),
(9, 15, 92.00, '2026-12-01T13:35:00'),
(10, 6, 76.00, '2026-12-05T15:55:00');

INSERT INTO Achievements (badge_name, tier_level) VALUES
('First Steps', 1),
('Perfect Score', 1),
('Perfect Score', 2),
('Week Warrior', 1),
('Week Warrior', 2),
('Month Master', 3),
('Early Bird', 1),
('Night Owl', 1),
('Quick Learner', 1),
('Polyglot', 2),
('XP Hunter', 1),
('XP Hunter', 2),
('XP Hunter', 3),
('Social Learner', 1),
('Dedicated Learner', 3);

INSERT INTO User_Achievements (user_id, achievement_id, unlocked_at, completed_at) VALUES
(1, 1, '2026-09-02T08:20:00', '2026-09-02T08:20:00'),
(1, 4, '2026-09-10T20:00:00', '2026-09-10T20:00:00'),
(1, 6, '2026-10-02T20:00:00', '2026-10-02T20:00:00'),
(2, 1, '2026-09-15T07:35:00', '2026-09-15T07:35:00'),
(2, 4, '2026-09-20T10:00:00', NULL),
(3, 1, '2026-10-01T18:25:00', '2026-10-01T18:25:00'),
(3, 2, '2026-10-20T14:05:00', '2026-10-20T14:05:00'),
(3, 8, '2026-10-02T22:50:00', '2026-10-02T22:50:00'),
(3, 4, '2026-10-08T18:00:00', '2026-10-08T18:00:00'),
(4, 1, '2026-11-05T09:55:00', '2026-11-05T09:55:00'),
(4, 4, '2026-11-06T09:00:00', NULL),
(5, 1, '2026-11-10T17:30:00', '2026-11-10T17:30:00'),
(7, 7, '2026-11-22T06:50:00', '2026-11-22T06:50:00'),
(7, 5, '2026-11-25T08:00:00', NULL),
(8, 8, '2026-11-25T23:15:00', '2026-11-25T23:15:00');


UPDATE u
SET total_xp = ISNULL((SELECT SUM(l.xp_reward)
FROM Lessons l
WHERE l.lesson_id IN (SELECT up.lesson_id
FROM User_Progress up
WHERE up.user_id = u.user_id)), 0)
FROM Users u;

UPDATE uc
SET course_xp = ISNULL((SELECT SUM(l.xp_reward)
FROM Lessons l
WHERE l.course_id = uc.course_id
AND l.lesson_id IN (SELECT up.lesson_id
FROM User_Progress up
WHERE up.user_id = uc.user_id)), 0),
last_accessed = ISNULL((SELECT MAX(up.completed_at)
FROM User_Progress up
JOIN Lessons l ON l.lesson_id = up.lesson_id
WHERE up.user_id = uc.user_id
AND l.course_id = uc.course_id), uc.last_accessed)
FROM User_Courses uc;

CREATE OR ALTER PROCEDURE sp_CompleteLesson
    @user_id INT,
    @lesson_id INT,
    @score DECIMAL(5,2)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF NOT EXISTS (SELECT 1 FROM Users WHERE user_id = @user_id)
    BEGIN
        THROW 50001, 'User does not exist.', 1;
    END;

    IF NOT EXISTS (SELECT 1 FROM Lessons WHERE lesson_id = @lesson_id)
    BEGIN
        THROW 50002, 'Lesson does not exist.', 1;
    END;

    IF EXISTS (
        SELECT 1
        FROM User_Progress
        WHERE user_id = @user_id AND lesson_id = @lesson_id
    )
    BEGIN
        UPDATE User_Progress
        SET
            score_percentage = CASE
                WHEN @score > score_percentage OR score_percentage IS NULL THEN @score
                ELSE score_percentage
            END,
            completed_at = GETDATE()
        WHERE user_id = @user_id AND lesson_id = @lesson_id;
    END
    ELSE
    BEGIN
        INSERT INTO User_Progress (user_id, lesson_id, score_percentage)
        VALUES (@user_id, @lesson_id, @score);
    END;

    SELECT
        u.user_id,
        u.username,
        u.total_xp,
        dbo.fn_CompletedLessons(u.user_id) AS completed_lessons
    FROM Users u
    WHERE u.user_id = @user_id;
END;

SELECT user_id, username, streak_count, total_xp,
dbo.fn_CompletedLessons(user_id) AS completed_lessons
FROM Users
ORDER BY total_xp DESC;
