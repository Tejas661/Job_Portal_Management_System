-- 1. Show all open jobs with company names.
SELECT j.job_id, j.title, c.company_name, j.job_type, j.location, j.salary_min, j.salary_max
FROM Jobs j JOIN Companies c ON j.company_id = c.company_id
WHERE j.status = 'Open'
ORDER BY j.posted_date DESC;

-- 2. Count total students.
SELECT COUNT(*) AS total_students FROM Students;

-- 3. Number of jobs posted by each company.
SELECT c.company_name, COUNT(j.job_id) AS jobs_posted
FROM Companies c LEFT JOIN Jobs j ON c.company_id = j.company_id
GROUP BY c.company_id, c.company_name
ORDER BY jobs_posted DESC;

-- 4. Applications per job.
SELECT j.title, COUNT(a.application_id) AS application_count
FROM Jobs j LEFT JOIN Applications a ON j.job_id = a.job_id
GROUP BY j.job_id, j.title
ORDER BY application_count DESC;

-- 5. Application status distribution.
SELECT status, COUNT(*) AS total
FROM Applications GROUP BY status ORDER BY total DESC;

-- 6. Students and their skills.
SELECT s.full_name, sk.skill_name, ss.proficiency
FROM Students s
JOIN Student_Skills ss ON s.student_id = ss.student_id
JOIN Skills sk ON ss.skill_id = sk.skill_id
ORDER BY s.full_name, sk.skill_name;

-- 7. Find students who know SQL.
SELECT DISTINCT s.student_id, s.full_name, s.email
FROM Students s
JOIN Student_Skills ss ON s.student_id = ss.student_id
JOIN Skills sk ON ss.skill_id = sk.skill_id
WHERE LOWER(sk.skill_name) = 'sql';

-- 8. List interview schedules with student, job and company.
SELECT s.full_name, j.title, c.company_name, i.interview_round,
       i.interview_datetime, i.mode, i.result
FROM Interviews i
JOIN Applications a ON i.application_id = a.application_id
JOIN Students s ON a.student_id = s.student_id
JOIN Jobs j ON a.job_id = j.job_id
JOIN Companies c ON j.company_id = c.company_id
ORDER BY i.interview_datetime;

-- 9. Students who have not applied to any job.
SELECT s.student_id, s.full_name
FROM Students s LEFT JOIN Applications a ON s.student_id = a.student_id
WHERE a.application_id IS NULL;

-- 10. Top 5 most applied jobs.
SELECT j.title, c.company_name, COUNT(a.application_id) AS applications
FROM Jobs j
JOIN Companies c ON j.company_id = c.company_id
LEFT JOIN Applications a ON j.job_id = a.job_id
GROUP BY j.job_id, j.title, c.company_name
ORDER BY applications DESC LIMIT 5;

-- 11. Jobs requiring Python.
SELECT DISTINCT j.job_id, j.title, c.company_name
FROM Jobs j
JOIN Companies c ON j.company_id = c.company_id
JOIN Job_Skills js ON j.job_id = js.job_id
JOIN Skills sk ON js.skill_id = sk.skill_id
WHERE sk.skill_name = 'Python' AND j.status = 'Open';

-- 12. Match students to jobs by number of overlapping skills.
SELECT s.full_name, j.title, COUNT(*) AS matching_skills
FROM Students s
JOIN Student_Skills ss ON s.student_id = ss.student_id
JOIN Job_Skills js ON ss.skill_id = js.skill_id
JOIN Jobs j ON js.job_id = j.job_id
WHERE j.status = 'Open'
GROUP BY s.student_id, j.job_id
ORDER BY matching_skills DESC, s.full_name;

-- 13. Average salary range by job type.
SELECT job_type, ROUND(AVG((salary_min + salary_max) / 2), 2) AS average_mid_salary
FROM Jobs WHERE salary_min IS NOT NULL AND salary_max IS NOT NULL
GROUP BY job_type;

-- 14. Companies with no currently open jobs.
SELECT c.company_name
FROM Companies c LEFT JOIN Jobs j
ON c.company_id = j.company_id AND j.status = 'Open'
WHERE j.job_id IS NULL;

-- 15. Application conversion summary.
SELECT
    COUNT(*) AS total_applications,
    SUM(CASE WHEN status = 'Shortlisted' THEN 1 ELSE 0 END) AS shortlisted,
    SUM(CASE WHEN status = 'Selected' THEN 1 ELSE 0 END) AS selected,
    ROUND(100.0 * SUM(CASE WHEN status = 'Selected' THEN 1 ELSE 0 END) / COUNT(*), 2) AS selected_percentage
FROM Applications;

-- 16. Students with at least 2 applications.
SELECT s.full_name, COUNT(a.application_id) AS applications
FROM Students s JOIN Applications a ON s.student_id = a.student_id
GROUP BY s.student_id, s.full_name
HAVING COUNT(a.application_id) >= 2;

-- 17. Upcoming interviews (relative to a chosen date; update date as needed).
SELECT * FROM Interviews
WHERE interview_datetime >= '2026-12-01 00:00'
ORDER BY interview_datetime;

-- 18. Jobs with no applications.
SELECT j.job_id, j.title
FROM Jobs j LEFT JOIN Applications a ON j.job_id = a.job_id
WHERE a.application_id IS NULL;

-- 19. Rank jobs by application count using a window function.
SELECT title, application_count,
       DENSE_RANK() OVER (ORDER BY application_count DESC) AS popularity_rank
FROM (
    SELECT j.job_id, j.title, COUNT(a.application_id) AS application_count
    FROM Jobs j LEFT JOIN Applications a ON j.job_id = a.job_id
    GROUP BY j.job_id, j.title
);

-- 20. Student skill profile as a comma-separated list.
SELECT s.full_name, GROUP_CONCAT(sk.skill_name, ', ') AS skills
FROM Students s
LEFT JOIN Student_Skills ss ON s.student_id = ss.student_id
LEFT JOIN Skills sk ON ss.skill_id = sk.skill_id
GROUP BY s.student_id, s.full_name;
