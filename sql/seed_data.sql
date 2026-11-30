INSERT INTO Students (full_name,email,phone,college,degree,graduation_year) VALUES
('Aarav Sharma','aarav@example.com','9876500001','Northview Institute','B.Tech CSE',2027),
('Meera Singh','meera@example.com','9876500002','City Engineering College','B.Tech IT',2026),
('Kabir Verma','kabir@example.com','9876500003','Northview Institute','BCA',2027),
('Ananya Gupta','ananya@example.com','9876500004','Metro University','B.Tech CSE',2026),
('Rohan Das','rohan@example.com','9876500005','City Engineering College','MCA',2025),
('Isha Patel','isha@example.com','9876500006','Metro University','B.Tech ECE',2027),
('Dev Malhotra','dev@example.com','9876500007','Northview Institute','B.Tech CSE',2026),
('Sana Khan','sana@example.com','9876500008','City Engineering College','BCA',2027);

INSERT INTO Companies (company_name,industry,website,location,contact_email) VALUES
('NexaTech','Information Technology','https://example.com/nexatech','Noida','careers@nexatech.example'),
('BrightByte','Software Development','https://example.com/brightbyte','Bengaluru','jobs@brightbyte.example'),
('FinEdge','FinTech','https://example.com/finedge','Gurugram','talent@finedge.example'),
('CloudSpring','Cloud Services','https://example.com/cloudspring','Hyderabad','hr@cloudspring.example'),
('PixelWorks','Design & Technology','https://example.com/pixelworks','Remote','people@pixelworks.example');

INSERT INTO Jobs (company_id,title,job_type,location,salary_min,salary_max,description,posted_date,deadline,status) VALUES
(1,'Junior Java Developer','Full-time','Noida',350000,550000,'Build and maintain Java applications.','2026-10-20','2026-12-20','Open'),
(2,'Frontend Developer Intern','Internship','Remote',12000,20000,'Work on accessible web interfaces.','2026-10-25','2026-12-10','Open'),
(3,'Data Analyst','Full-time','Gurugram',400000,650000,'Analyze business data and prepare reports.','2026-10-28','2026-12-15','Open'),
(4,'Python Developer Intern','Internship','Hyderabad',15000,25000,'Assist with Python services and testing.','2026-11-01','2026-12-18','Open'),
(5,'UI Designer','Part-time','Remote',18000,30000,'Create user-friendly product designs.','2026-11-05','2026-12-12','Open'),
(1,'SQL Developer','Full-time','Noida',380000,600000,'Write and optimize SQL queries.','2026-09-15','2026-10-30','Closed'),
(2,'Backend Developer','Full-time','Bengaluru',500000,800000,'Develop APIs and backend services.','2026-11-10','2027-01-10','Open'),
(3,'Business Analyst Intern','Internship','Gurugram',10000,18000,'Support research and documentation.','2026-11-15','2026-12-30','Open');

INSERT INTO Skills (skill_name) VALUES
('Java'),('Python'),('SQL'),('HTML'),('CSS'),('JavaScript'),
('React'),('Data Analysis'),('Communication'),('Figma'),('Git'),('Problem Solving');

INSERT INTO Student_Skills (student_id,skill_id,proficiency) VALUES
(1,1,'Intermediate'),(1,3,'Intermediate'),(1,11,'Beginner'),(1,12,'Intermediate'),
(2,2,'Advanced'),(2,3,'Intermediate'),(2,8,'Advanced'),(2,9,'Advanced'),
(3,1,'Beginner'),(3,4,'Intermediate'),(3,5,'Intermediate'),(3,6,'Beginner'),
(4,2,'Intermediate'),(4,3,'Advanced'),(4,8,'Intermediate'),(4,12,'Advanced'),
(5,2,'Intermediate'),(5,3,'Advanced'),(5,11,'Intermediate'),
(6,4,'Advanced'),(6,5,'Intermediate'),(6,6,'Intermediate'),
(7,1,'Advanced'),(7,3,'Intermediate'),(7,11,'Intermediate'),
(8,10,'Advanced'),(8,4,'Intermediate'),(8,9,'Advanced');

INSERT INTO Job_Skills (job_id,skill_id,importance) VALUES
(1,1,'Required'),(1,3,'Required'),(1,12,'Preferred'),
(2,4,'Required'),(2,5,'Required'),(2,6,'Required'),(2,7,'Preferred'),
(3,2,'Preferred'),(3,3,'Required'),(3,8,'Required'),
(4,2,'Required'),(4,11,'Preferred'),
(5,10,'Required'),(5,4,'Preferred'),
(6,1,'Required'),(6,3,'Required'),
(7,2,'Preferred'),(7,3,'Required'),(7,11,'Required'),
(8,3,'Preferred'),(8,8,'Required'),(8,9,'Required');

INSERT INTO Applications (student_id,job_id,applied_at,status,resume_link,cover_note) VALUES
(1,1,'2026-10-22','Under Review','resumes/aarav.pdf','Interested in Java development.'),
(2,3,'2026-10-29','Shortlisted','resumes/meera.pdf','I enjoy working with data.'),
(3,2,'2026-10-30','Applied','resumes/kabir.pdf','Frontend learner and builder.'),
(4,3,'2026-11-02','Selected','resumes/ananya.pdf','Strong SQL and analytics skills.'),
(5,4,'2026-11-03','Rejected','resumes/rohan.pdf','Python development applicant.'),
(6,2,'2026-11-06','Under Review','resumes/isha.pdf','Interested in frontend development.'),
(7,7,'2026-11-12','Applied','resumes/dev.pdf','Backend development applicant.'),
(8,5,'2026-11-16','Shortlisted','resumes/sana.pdf','Interested in UI design.'),
(1,7,'2026-11-18','Applied','resumes/aarav.pdf','Also interested in backend roles.'),
(2,8,'2026-11-19','Applied','resumes/meera.pdf','Interested in business analysis.');

INSERT INTO Interviews (application_id,interview_round,interview_datetime,mode,meeting_link,interviewer_name,result) VALUES
(2,'Technical Round','2026-12-03 11:00','Online','https://example.com/meeting/1','Priya Nair','Pending'),
(4,'HR Round','2026-12-05 14:30','Online','https://example.com/meeting/2','Amit Rao','Passed'),
(8,'Portfolio Review','2026-12-07 10:00','Online','https://example.com/meeting/3','Neha Kapoor','Pending'),
(1,'Initial Screening','2026-12-09 12:00','Phone',NULL,'Rahul Mehta','Pending');
