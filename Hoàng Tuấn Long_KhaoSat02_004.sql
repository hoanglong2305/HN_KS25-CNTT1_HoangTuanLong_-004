CREATE DATABASE ks02;
USE ks02;


-- Phần 01
CREATE TABLE Majors(
	major_id VARCHAR(5) PRIMARY KEY,
    major_name VARCHAR(150) UNIQUE NOT NULL,
    department VARCHAR(100) NOT NULL,
    duration_years INT NOT NULL,
    tuition_fee DECIMAL(15,2) NOT NULL,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE Candidates(
	candidate_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL,
    hometown VARCHAR(100) NOT NULL
);

CREATE TABLE Applications(
	app_id INT PRIMARY KEY AUTO_INCREMENT,
    candidate_id VARCHAR(5),
    major_id VARCHAR(5),
    apply_date DATE,
    priority_score DECIMAL(4,2),
    FOREIGN KEY (candidate_id) REFERENCES Candidates(candidate_id),
    FOREIGN KEY (major_id) REFERENCES Majors(major_id)
);

CREATE TABLE Admissions(
	admission_id INT PRIMARY KEY AUTO_INCREMENT,
    app_id INT NOT NULL,
    total_score DECIMAL(4,2) NOT NULL,
    result VARCHAR(50),
	FOREIGN KEY (app_id) REFERENCES Applications(app_id)
);

-- 1
ALTER TABLE Majors
MODIFY COLUMN tuition_fee
DECIMAL(15,2) NOT NULL CHECK (tuition_fee>0);

-- 2
ALTER TABLE Majors
MODIFY COLUMN status
VARCHAR(20) DEFAULT 'Active';

-- 3
ALTER TABLE Candidates
ADD COLUMN birth_year INT;

-- Phần 02
INSERT INTO Majors(major_id, major_name, department, duration_years, tuition_fee, status)
VALUES
('M01', 'Công nghệ thông tin', 'CNTT', 4, 30000000.00, 'Active'), 
('M02', 'Quản trị kinh doanh', 'Kinh tế', 4, 25000000.00, 'Active'), 
('M03', 'Ngôn ngữ Anh', 'Ngoại ngữ', 4, 22000000.00, 'Full'), 
('M04', 'Kỹ thuật ô tô', 'Cơ khí', 5, 28000000.00, 'Active'), 
('M05', 'Trí tuệ nhân tạo', 'CNTT', 4, 45000000.00, 'Active');

SELECT * FROM Majors;

INSERT INTO Candidates(candidate_id, full_name, email, phone, hometown, birth_year)
VALUES
('C01', 'Nguyễn Phan Anh', 'anh.np@gmail.com', '0912345678', 'Hà Nội', 2006), 
('C02', 'Trần Thị Mai', 'mai.tt@gmail.com', '0987654321', 'Đà Nẵng', 2006), 
('C03', 'Nguyễn Minh Khôi', 'khoi.nm@gmail.com', '0944556677', 'Hải Phòng', 2005), 
('C04', 'Lê Bảo Châu', 'chau.lb@gmail.com', '0966112233', 'TP HCM', 2006), 
('C05', 'Ngô Quang Đăng', 'dang.nq@gmail.com', '0977889900', 'Cần Thơ', 2006);

SELECT * FROM Candidates;

INSERT INTO Applications(app_id, candidate_id, major_id, apply_date, priority_score)
VALUES
(1, 'C01', 'M01', '2025-11-10', 0.50), 
(2, 'C03', 'M05', '2025-11-12', 0.00), 
(3, 'C05', 'M01', '2025-11-15', 1.00), 
(4, 'C02', 'M02', '2025-12-01', 0.00), 
(5, 'C01', 'M05', '2025-12-05', 0.50), 
(6, 'C04', 'M03', '2025-12-10', 0.00);

SELECT * FROM Applications;

INSERT INTO Admissions(admission_id, app_id, total_score, result)
VALUES
(1, 1, 27.50, 'Admitted'), 
(2, 2, 24.00, 'Pending'), 
(3, 3, 29.00, 'Admitted');

SELECT * FROM Admissions;

UPDATE Candidates
SET hometown = 'Quảng Nam'
WHERE candidate_id = 'C02';

SELECT * FROM Candidates;

UPDATE Majors
SET tuition_fee = tuition_fee * 0.9
WHERE department = 'Ngoại Ngữ';

SELECT * FROM Majors;

DELETE FROM Admissions
WHERE result = 'Rejected';

UPDATE Majors
SET status = 'Full'
WHERE tuition_fee > 40000000;

UPDATE Applications
SET priority_score = 0
WHERE (apply_date > '2025-10-31' AND apply_date < '2025-12-01') AND priority_score IS NULL;

-- Phần 03
-- Cơ bản
-- 1
SELECT * FROM Majors
WHERE tuition_fee BETWEEN 20000000 AND 30000000;

-- 2
SELECT full_name, email FROM Candidates
WHERE full_name LIKE 'Nguyễn%';

-- 3
SELECT major_name, department FROM Majors
ORDER BY tuition_fee DESC;

-- 4
SELECT full_name, birth_year FROM Candidates
ORDER BY birth_year ASC
LIMIT 3;

SELECT full_name, birth_year FROM Candidates
ORDER BY birth_year DESC
LIMIT 3;

-- 5
SELECT * FROM Applications
WHERE apply_date > '2025-10-31' AND apply_date < '2025-12-01';

-- 6
SELECT * FROM Majors
WHERE major_name LIKE 'Công nghệ%' OR major_name LIKE '%Anh';

-- 7
SELECT * FROM Applications
WHERE priority_score BETWEEN 0.25 AND 0.75;

-- 8
SELECT * FROM Candidates
ORDER BY hometown ASC;

-- Nâng cao
-- 1
SELECT a.app_id, c.full_name, m.major_name, a.apply_date FROM Applications a
JOIN Candidates c
ON c.candidate_id = a.candidate_id
JOIN Majors m
ON m.major_id = a.major_id
WHERE c.hometown = 'Hà Nội';

-- 2
SELECT department, COUNT(department) AS 'Ngành đào tạo' FROM Majors
GROUP BY department;

-- 3
SELECT m.major_name, COUNT(a.major_id) AS 'Tổng số hồ sơ đăng kí' FROM Applications a
RIGHT JOIN Majors m
ON a.major_id = m.major_id
GROUP BY m.major_name;

-- 4
SELECT m.major_name FROM Applications a
RIGHT JOIN Majors m
ON a.major_id = m.major_id
WHERE a.major_id IS NULL;

-- 5
SELECT SUM(m.tuition_fee) AS 'Tổng học phí thu được từ các thí sinh' FROM Applications a
JOIN Admissions ad
ON a.app_id = ad.app_id
JOIN Majors m
ON m.major_id = a.major_id
JOIN Candidates c
ON c.candidate_id = a.candidate_id
WHERE result = 'Admitted';

-- 6
SELECT c.full_name, COUNT(a.candidate_id) AS so_nganh_dki FROM Applications a
JOIN Candidates c
ON a.candidate_id = c.candidate_id
GROUP BY c.full_name
HAVING so_nganh_dki >= 2;

-- 7
SELECT major_name, MAX(tuition_fee) FROM Majors
GROUP BY major_name;

-- 8
SELECT c.full_name, m.major_id, m.major_name, c.email, c.phone, c.hometown FROM Applications a
JOIN Admissions ad
ON a.app_id = ad.app_id
JOIN Candidates c
ON c.candidate_id = a.candidate_id
JOIN Majors m
ON m.major_id = a.major_id
WHERE c.birth_year = 2006 AND ad.result = 'Admitted' AND m.major_name = 'Công Nghệ Thông Tin';