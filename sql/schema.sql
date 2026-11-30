PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS Students (
    student_id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    phone TEXT,
    college TEXT,
    degree TEXT,
    graduation_year INTEGER,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Companies (
    company_id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_name TEXT NOT NULL UNIQUE,
    industry TEXT,
    website TEXT,
    location TEXT,
    contact_email TEXT NOT NULL UNIQUE,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Jobs (
    job_id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    job_type TEXT NOT NULL CHECK(job_type IN ('Internship','Full-time','Part-time','Contract')),
    location TEXT,
    salary_min REAL,
    salary_max REAL,
    description TEXT,
    posted_date TEXT NOT NULL,
    deadline TEXT,
    status TEXT NOT NULL DEFAULT 'Open' CHECK(status IN ('Open','Closed','Draft')),
    FOREIGN KEY (company_id) REFERENCES Companies(company_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Applications (
    application_id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INTEGER NOT NULL,
    job_id INTEGER NOT NULL,
    applied_at TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'Applied'
        CHECK(status IN ('Applied','Under Review','Shortlisted','Rejected','Selected','Withdrawn')),
    resume_link TEXT,
    cover_note TEXT,
    UNIQUE(student_id, job_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (job_id) REFERENCES Jobs(job_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Skills (
    skill_id INTEGER PRIMARY KEY AUTOINCREMENT,
    skill_name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS Student_Skills (
    student_id INTEGER NOT NULL,
    skill_id INTEGER NOT NULL,
    proficiency TEXT CHECK(proficiency IN ('Beginner','Intermediate','Advanced')),
    PRIMARY KEY (student_id, skill_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES Skills(skill_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Job_Skills (
    job_id INTEGER NOT NULL,
    skill_id INTEGER NOT NULL,
    importance TEXT DEFAULT 'Required' CHECK(importance IN ('Required','Preferred')),
    PRIMARY KEY (job_id, skill_id),
    FOREIGN KEY (job_id) REFERENCES Jobs(job_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES Skills(skill_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Interviews (
    interview_id INTEGER PRIMARY KEY AUTOINCREMENT,
    application_id INTEGER NOT NULL,
    interview_round TEXT NOT NULL,
    interview_datetime TEXT NOT NULL,
    mode TEXT CHECK(mode IN ('Online','Offline','Phone')),
    meeting_link TEXT,
    interviewer_name TEXT,
    result TEXT DEFAULT 'Pending' CHECK(result IN ('Pending','Passed','Failed','Rescheduled')),
    FOREIGN KEY (application_id) REFERENCES Applications(application_id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_jobs_status ON Jobs(status);
CREATE INDEX IF NOT EXISTS idx_jobs_company ON Jobs(company_id);
CREATE INDEX IF NOT EXISTS idx_applications_student ON Applications(student_id);
CREATE INDEX IF NOT EXISTS idx_applications_job ON Applications(job_id);
CREATE INDEX IF NOT EXISTS idx_interviews_datetime ON Interviews(interview_datetime);
