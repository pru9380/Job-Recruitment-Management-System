USE JobRecruitmentDB;
CREATE TABLE Companies (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    industry VARCHAR(50)
);
SHOW TABLES;
SHOW TABLES;
CREATE TABLE Candidates (
    candidate_id INT PRIMARY KEY AUTO_INCREMENT,
    candidate_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    qualification VARCHAR(100)
);
CREATE TABLE Candidates (
    candidate_id INT PRIMARY KEY AUTO_INCREMENT,
    candidate_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    qualification VARCHAR(100)
);
SHOW TABLES;
USE JobRecruitmentDB;

CREATE TABLE Jobs (
    job_id INT PRIMARY KEY AUTO_INCREMENT,
    company_id INT,
    job_title VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2),
    FOREIGN KEY (company_id)
    REFERENCES Companies(company_id)
);
SHOW TABLES;
CREATE TABLE Applications (
    application_id INT PRIMARY KEY AUTO_INCREMENT,
    candidate_id INT,
    job_id INT,
    application_date DATE,
    status VARCHAR(30),
    FOREIGN KEY (candidate_id)
    REFERENCES Candidates(candidate_id),
    FOREIGN KEY (job_id)
    REFERENCES Jobs(job_id)
);
CREATE TABLE Interviews (
    interview_id INT PRIMARY KEY AUTO_INCREMENT,
    application_id INT,
    interview_date DATE,
    result VARCHAR(30),
    FOREIGN KEY (application_id)
    REFERENCES Applications(application_id)
);
SHOW TABLES;
INSERT INTO Companies
(company_name, location, industry)
VALUES
('Infosys', 'Bangalore', 'IT'),
('Wipro', 'Bangalore', 'IT'),
('TCS', 'Chennai', 'IT'),
('Accenture', 'Hyderabad', 'IT'),
('Tech Mahindra', 'Pune', 'IT');
INSERT INTO Candidates
(candidate_name, email, qualification)
VALUES
('Ananya', 'ananya@gmail.com', 'BE'),
('Rahul', 'rahul@gmail.com', 'BCA'),
('Priya', 'priya@gmail.com', 'BE'),
('Kiran', 'kiran@gmail.com', 'MCA'),
('Sneha', 'sneha@gmail.com', 'BTech');
INSERT INTO Jobs
(company_id, job_title, salary)
VALUES
(1, 'SQL Developer', 35000),
(2, 'Data Analyst', 30000),
(3, 'Python Developer', 40000),
(4, 'Business Analyst', 32000),
(5, 'Software Developer', 45000);
INSERT INTO Applications
(candidate_id, job_id, application_date, status)
VALUES
(1, 1, '2026-12-01', 'Selected'),
(2, 2, '2026-12-02', 'Applied'),
(3, 3, '2026-12-03', 'Interview'),
(4, 4, '2026-12-04', 'Rejected'),
(5, 5, '2026-12-05', 'Selected'),
(1, 2, '2026-12-06', 'Interview');
INSERT INTO Interviews
(application_id, interview_date, result)
VALUES
(1, '2026-12-07', 'Passed'),
(3, '2026-12-08', 'Pending'),
(5, '2026-12-09', 'Passed'),
(6, '2026-12-10', 'Pending');
SELECT * FROM Companies;

SELECT * FROM Candidates;

SELECT * FROM Jobs;

SELECT * FROM Applications;

SELECT * FROM Interviews;
SELECT
    c.candidate_name,
    c.qualification,
    co.company_name,
    j.job_title,
    j.salary,
    a.application_date,
    a.status
FROM Applications a
JOIN Candidates c
    ON a.candidate_id = c.candidate_id
JOIN Jobs j
    ON a.job_id = j.job_id
JOIN Companies co
    ON j.company_id = co.company_id;
SELECT
    status,
    COUNT(*) AS total_applications
FROM Applications
GROUP BY status
ORDER BY total_applications DESC;    
SELECT
    job_title,
    salary
FROM Jobs
ORDER BY salary DESC;
USE JobRecruitmentDB;

SELECT
    c.candidate_name,
    c.qualification,
    co.company_name,
    j.job_title,
    j.salary,
    a.application_date,
    a.status
FROM Applications a
JOIN Candidates c
    ON a.candidate_id = c.candidate_id
JOIN Jobs j
    ON a.job_id = j.job_id
JOIN Companies co
    ON j.company_id = co.company_id;
USE JobRecruitmentDB;

SELECT
    status,
    COUNT(*) AS total_applications
FROM Applications
GROUP BY status
ORDER BY total_applications DESC;
USE JobRecruitmentDB;

SELECT
    job_title,
    salary
FROM Jobs
ORDER BY salary DESC;    
USE JobRecruitmentDB;

SELECT
    co.company_name,
    COUNT(j.job_id) AS total_jobs,
    AVG(j.salary) AS average_salary
FROM Companies co
JOIN Jobs j
    ON co.company_id = j.company_id
GROUP BY co.company_name
HAVING AVG(j.salary) >= 30000
ORDER BY average_salary DESC;
USE JobRecruitmentDB;

SELECT
    job_title,
    salary
FROM Jobs
WHERE salary > (
    SELECT AVG(salary)
    FROM Jobs
)
ORDER BY salary DESC;
SELECT job_title, salary
FROM Jobs
WHERE salary > (
    SELECT AVG(salary)
    FROM Jobs
)
ORDER BY salary DESC;
USE JobRecruitmentDB;

SELECT
    status,
    COUNT(*) AS total_applications,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Applications),
        2
    ) AS percentage
FROM Applications
GROUP BY status
ORDER BY percentage DESC;
SELECT
    company_name,
    COUNT(*) AS total_applications
FROM Applications
GROUP BY company_name
ORDER BY total_applications DESC;
SELECT
    J.company_name,
    COUNT(*) AS total_applications
FROM Applications A
INNER JOIN Jobs J
ON A.job_id = J.job_id
GROUP BY J.company_name
ORDER BY total_applications DESC;
SELECT
    company_name,
    COUNT(*) AS total_applications
FROM Applications
GROUP BY company_name
ORDER BY total_applications DESC;
DESCRIBE Applications;
DESCRIBE Jobs;
DESCRIBE Applications;
SELECT
    A.application_id,
    A.candidate_id,
    J.job_title,
    J.salary,
    A.application_date,
    A.status
FROM Applications A
INNER JOIN Jobs J
ON A.job_id = J.job_id;
DESCRIBE Companies;
SELECT
    C.company_name,
    C.location,
    C.industry,
    COUNT(A.application_id) AS total_applications
FROM Companies C
INNER JOIN Jobs J
    ON C.company_id = J.company_id
INNER JOIN Applications A
    ON J.job_id = A.job_id
GROUP BY
    C.company_id,
    C.company_name,
    C.location,
    C.industry
ORDER BY total_applications DESC;
SELECT
    C.company_name,
    COUNT(A.application_id) AS total_applications
FROM Companies C
LEFT JOIN Jobs J
    ON C.company_id = J.company_id
LEFT JOIN Applications A
    ON J.job_id = A.job_id
GROUP BY C.company_id, C.company_name
ORDER BY total_applications DESC;
SELECT
    job_id,
    job_title,
    salary
FROM Jobs
WHERE salary > (
    SELECT AVG(salary)
    FROM Jobs
);
SELECT
    application_id,
    candidate_id,
    status,
    CASE
        WHEN status = 'Selected' THEN 'Successful'
        WHEN status = 'Interview' THEN 'In Progress'
        WHEN status = 'Rejected' THEN 'Unsuccessful'
        WHEN status = 'Applied' THEN 'Pending'
        ELSE 'Other'
    END AS application_result
FROM Applications;
CREATE VIEW Recruitment_View AS
SELECT
    A.application_id,
    A.candidate_id,
    J.job_title,
    J.salary,
    C.company_name,
    A.application_date,
    A.status
FROM Applications A
INNER JOIN Jobs J
    ON A.job_id = J.job_id
INNER JOIN Companies C
    ON J.company_id = C.company_id;
SELECT * FROM Recruitment_View;
    DELIMITER //

CREATE PROCEDURE GetApplicationsByStatus(
    IN p_status VARCHAR(30)
)
BEGIN
    SELECT *
    FROM Applications
    WHERE status = p_status;
END //

DELIMITER ;
CALL GetApplicationsByStatus('Selected');
 