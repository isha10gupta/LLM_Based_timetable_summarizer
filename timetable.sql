-- -----------------------------------------
-- BATCH 1: SEMESTER 3 (3A, 3B, 3C, 3D)
-- clean SQL file for MySQL import
-- -----------------------------------------

DROP DATABASE IF EXISTS timetable_db_batch1;
CREATE DATABASE timetable_db_batch1;
USE timetable_db_batch1;

-- -----------------------------------------
-- TABLES
-- -----------------------------------------

CREATE TABLE semesters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(10) UNIQUE NOT NULL
);

CREATE TABLE sections (
    id INT AUTO_INCREMENT PRIMARY KEY,
    semester_id INT NOT NULL,
    section_name VARCHAR(10) NOT NULL,
    room VARCHAR(50),
    UNIQUE(semester_id, section_name),
    FOREIGN KEY (semester_id) REFERENCES semesters(id)
);

CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(50),
    course_name VARCHAR(200)
);

CREATE TABLE faculty (
    id INT AUTO_INCREMENT PRIMARY KEY,
    faculty_name VARCHAR(200),
    short_code VARCHAR(20)
);

CREATE TABLE timetable (
    id INT AUTO_INCREMENT PRIMARY KEY,
    section_id INT NOT NULL,
    day VARCHAR(20) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    slot INT NOT NULL,
    subject VARCHAR(255),
    course_code VARCHAR(50),
    location VARCHAR(200),
    FOREIGN KEY (section_id) REFERENCES sections(id)
);

-- -----------------------------------------
-- INSERT SEMESTER
-- -----------------------------------------

INSERT INTO semesters (name) VALUES ('3');

-- -----------------------------------------
-- INSERT SECTIONS
-- -----------------------------------------

INSERT INTO sections (semester_id, section_name, room)
SELECT id, '3A', 'LHC 301' FROM semesters WHERE name='3';

INSERT INTO sections (semester_id, section_name, room)
SELECT id, '3B', 'LHC 303' FROM semesters WHERE name='3';

INSERT INTO sections (semester_id, section_name, room)
SELECT id, '3C', 'LHC 304' FROM semesters WHERE name='3';

INSERT INTO sections (semester_id, section_name, room)
SELECT id, '3D', 'LHC 305' FROM semesters WHERE name='3';

-- -----------------------------------------
-- COURSE LIST
-- -----------------------------------------

INSERT INTO courses (course_code, course_name) VALUES
('CS31','MATHS'),
('CS32','DD&CO'),
('CS33','DS'),
('CS34','OOP'),
('CS35','DMS'),
('CSL36','DS LAB'),
('CSL37','OOP LAB'),
('UHV38','UHV'),
('CSAEC310','AEC'),
('CS31TUT','MATHS TUT'),
('CS35TUT','DMS TUT');

-- -----------------------------------------
-- FACULTY LIST
-- -----------------------------------------

INSERT INTO faculty (faculty_name, short_code) VALUES
('Dr S Ramprasad','RP'),
('Dr Manjula R Chougala','MRC'),
('Akshatha Kamath','AKK'),
('Dr S Rajarajeshwari','SRR'),
('Dr Geetha J','JGR'),
('Dr Parkavi A','APK'),
('Dr Chandrika Prasad','CP'),
('Dr S Suresh Babu','RSB'),
('Dr Akshata S Bhayyar','ASB'),
('Dr Sushma B','SB'),
('Mamatha A','MA'),
('Soumya CS','SCS'),
('Veena G S','VGS'),
('Dr Bharathi M','BMC'),
('Dr Sangeetha J','SJ'),
('Uzma Sulthana','US'),
('Dr Mallegowda','MG'),
('Dr Manidipa Pal','MDP'),
('Nandini S B','NSB'),
('Pradeep Kumar D','DPK'),
('Dr Seema S','SS');

-- -----------------------------------------
-- GET SECTION IDs
-- -----------------------------------------

SET @sec3a = (SELECT id FROM sections WHERE section_name='3A');
SET @sec3b = (SELECT id FROM sections WHERE section_name='3B');
SET @sec3c = (SELECT id FROM sections WHERE section_name='3C');
SET @sec3d = (SELECT id FROM sections WHERE section_name='3D');

-- -----------------------------------------
-- INSERT TIMETABLE FOR 3A
-- -----------------------------------------

-- Monday
INSERT INTO timetable VALUES
(NULL, @sec3a, 'Monday','09:00','09:55',1,'DD&CO','CS32','LHC 301'),
(NULL, @sec3a, 'Monday','09:55','10:50',2,'DMS','CS35','LHC 301'),
(NULL, @sec3a, 'Monday','11:05','12:00',3,'MATHS','CS31','LHC 301'),
(NULL, @sec3a, 'Monday','12:00','12:55',4,'DS','CS33','LHC 301'),
(NULL, @sec3a, 'Monday','13:45','14:40',5,'OOP LAB','CSL37','CSE LAB4'),
(NULL, @sec3a, 'Monday','14:40','15:35',6,'OOP LAB','CSL37','CSE LAB4');

-- Tuesday
INSERT INTO timetable VALUES
(NULL, @sec3a, 'Tuesday','09:00','09:55',1,'MATHS','CS31','LHC 301'),
(NULL, @sec3a, 'Tuesday','09:55','10:50',2,'MATHS TUT','CS31TUT','LHC 301'),
(NULL, @sec3a, 'Tuesday','11:05','12:00',3,'MATHS','CS31','LHC 301'),
(NULL, @sec3a, 'Tuesday','12:00','12:55',4,'MATHS TUT','CS31TUT','LHC 301'),
(NULL, @sec3a, 'Tuesday','13:45','14:40',5,'DS LAB','CSL36','CSE LAB1'),
(NULL, @sec3a, 'Tuesday','14:40','15:35',6,'DS LAB','CSL36','CSE LAB1'),
(NULL, @sec3a, 'Tuesday','15:35','16:30',7,'UHV','UHV38','LHC 301');

-- Wednesday
INSERT INTO timetable VALUES
(NULL, @sec3a, 'Wednesday','09:00','09:55',1,'DMS TUT','CS35TUT','LHC 301'),
(NULL, @sec3a, 'Wednesday','09:55','10:50',2,'DMS TUT','CS35TUT','LHC 301'),
(NULL, @sec3a, 'Wednesday','11:05','12:00',3,'OOP','CS34','LHC 301'),
(NULL, @sec3a, 'Wednesday','12:00','12:55',4,'UHV','UHV38','LHC 301'),
(NULL, @sec3a, 'Wednesday','13:45','14:40',5,'MATHS','CS31','LHC 301'),
(NULL, @sec3a, 'Wednesday','14:40','15:35',6,'DD&CO','CS32','LHC 301');

-- Thursday
INSERT INTO timetable VALUES
(NULL, @sec3a, 'Thursday','09:00','09:55',1,'OOP','CS34','LHC 301'),
(NULL, @sec3a, 'Thursday','09:55','10:50',2,'DMS','CS35','LHC 301'),
(NULL, @sec3a, 'Thursday','11:05','12:00',3,'DD&CO','CS32','LHC 301'),
(NULL, @sec3a, 'Thursday','12:00','12:55',4,'MATHS','CS31','LHC 301');

-- Friday
INSERT INTO timetable VALUES
(NULL, @sec3a, 'Friday','09:00','09:55',1,'DS','CS33','LHC 301'),
(NULL, @sec3a, 'Friday','09:55','10:50',2,'OOP','CS34','LHC 301'),
(NULL, @sec3a, 'Friday','11:05','12:00',3,'DD&CO','CS32','LHC 301'),
(NULL, @sec3a, 'Friday','13:45','14:40',5,'OOP LAB','CSL37','CSE LAB4'),
(NULL, @sec3a, 'Friday','14:40','15:35',6,'DD&CO LAB','CS32','CSE LAB4');

-- Saturday
INSERT INTO timetable VALUES
(NULL, @sec3a, 'Saturday','09:00','09:55',1,'AEC','CSAEC310','CSE LAB1'),
(NULL, @sec3a, 'Saturday','09:55','10:50',2,'DS','CS33','LHC 301');

-- -----------------------------------------
-- INSERT TIMETABLE FOR 3B
-- -----------------------------------------

INSERT INTO timetable VALUES
(NULL, @sec3b,'Monday','09:00','09:55',1,'DD&CO LAB','CS32','CSE LAB4'),
(NULL, @sec3b,'Monday','09:55','10:50',2,'DD&CO LAB','CS32','CSE LAB4'),
(NULL, @sec3b,'Monday','11:05','12:00',3,'OOP','CS34','LHC 303'),
(NULL, @sec3b,'Monday','12:00','12:55',4,'DS','CS33','LHC 303'),
(NULL, @sec3b,'Monday','13:45','14:40',5,'MATHS','CS31','LHC 303');

-- Tuesday
INSERT INTO timetable VALUES
(NULL, @sec3b,'Tuesday','09:00','09:55',1,'DMS','CS35','LHC 303'),
(NULL, @sec3b,'Tuesday','09:55','10:50',2,'MATHS TUT','CS31TUT','LHC 303'),
(NULL, @sec3b,'Tuesday','11:05','12:00',3,'MATHS','CS31','LHC 303'),
(NULL, @sec3b,'Tuesday','12:00','12:55',4,'DD&CO','CS32','LHC 303'),
(NULL, @sec3b,'Tuesday','13:45','14:40',5,'DS','CS33','LHC 303'),
(NULL, @sec3b,'Tuesday','14:40','15:35',6,'AEC','CSAEC310','CSE LAB1');

-- Wednesday
INSERT INTO timetable VALUES
(NULL, @sec3b,'Wednesday','09:00','09:55',1,'DS LAB','CSL36','CSE LAB1'),
(NULL, @sec3b,'Wednesday','09:55','10:50',2,'DS LAB','CSL36','CSE LAB1'),
(NULL, @sec3b,'Wednesday','11:05','12:00',3,'UHV','UHV38','LHC 303'),
(NULL, @sec3b,'Wednesday','12:00','12:55',4,'OOP','CS34','LHC 303'),
(NULL, @sec3b,'Wednesday','13:45','14:40',5,'MATHS','CS31','LHC 303'),
(NULL, @sec3b,'Wednesday','14:40','15:35',6,'DD&CO','CS32','LHC 303');

-- Thursday
INSERT INTO timetable VALUES
(NULL, @sec3b,'Thursday','09:00','09:55',1,'MATHS','CS31','LHC 303'),
(NULL, @sec3b,'Thursday','09:55','10:50',2,'DMS','CS35','LHC 303'),
(NULL, @sec3b,'Thursday','11:05','12:00',3,'OOP LAB','CSL37','CSE LAB4'),
(NULL, @sec3b,'Thursday','12:00','12:55',4,'OOP LAB','CSL37','CSE LAB4');

-- Friday
INSERT INTO timetable VALUES
(NULL, @sec3b,'Friday','09:00','09:55',1,'OOP','CS34','LHC 303'),
(NULL, @sec3b,'Friday','09:55','10:50',2,'DD&CO','CS32','LHC 303'),
(NULL, @sec3b,'Friday','11:05','12:00',3,'DS','CS33','LHC 303'),
(NULL, @sec3b,'Friday','12:00','12:55',4,'UHV','UHV38','LHC 303');

-- Saturday
INSERT INTO timetable VALUES
(NULL, @sec3b,'Saturday','09:00','09:55',1,'DMS TUT','CS35TUT','LHC 303'),
(NULL, @sec3b,'Saturday','09:55','10:50',2,'DMS TUT','CS35TUT','LHC 303');

-- -----------------------------------------
-- INSERT TIMETABLE FOR 3C
-- -----------------------------------------

INSERT INTO timetable VALUES
(NULL, @sec3c,'Monday','09:00','09:55',1,'OOP','CS34','LHC 304'),
(NULL, @sec3c,'Monday','09:55','10:50',2,'DS','CS33','LHC 304'),
(NULL, @sec3c,'Monday','11:05','12:00',3,'DD&CO','CS32','LHC 304'),
(NULL, @sec3c,'Monday','12:00','12:55',4,'MATHS','CS31','LHC 304');

-- Tuesday
INSERT INTO timetable VALUES
(NULL, @sec3c,'Tuesday','09:00','09:55',1,'UHV','UHV38','LHC 304'),
(NULL, @sec3c,'Tuesday','09:55','10:50',2,'DD&CO','CS32','LHC 304'),
(NULL, @sec3c,'Tuesday','11:05','12:00',3,'OOP LAB','CSL37','CSE LAB4'),
(NULL, @sec3c,'Tuesday','12:00','12:55',4,'OOP LAB','CSL37','CSE LAB4'),
(NULL, @sec3c,'Tuesday','13:45','14:40',5,'AEC','CSAEC310','CSE LAB2'),
(NULL, @sec3c,'Tuesday','14:40','15:35',6,'OOP','CS34','LHC 304');

-- Wednesday
INSERT INTO timetable VALUES
(NULL, @sec3c,'Wednesday','09:00','09:55',1,'DMS TUT','CS35TUT','LHC 304'),
(NULL, @sec3c,'Wednesday','09:55','10:50',2,'DMS TUT','CS35TUT','LHC 304'),
(NULL, @sec3c,'Wednesday','11:05','12:00',3,'DD&CO LAB','CS32','CSE LAB4'),
(NULL, @sec3c,'Wednesday','12:00','12:55',4,'DD&CO LAB','CS32','CSE LAB4'),
(NULL, @sec3c,'Wednesday','13:45','14:40',5,'MATHS TUT','CS31TUT','LHC 304'),
(NULL, @sec3c,'Wednesday','14:40','15:35',6,'MATHS TUT','CS31TUT','LHC 304');

-- Thursday
INSERT INTO timetable VALUES
(NULL, @sec3c,'Thursday','09:00','09:55',1,'DD&CO','CS32','LHC 304'),
(NULL, @sec3c,'Thursday','09:55','10:50',2,'DS','CS33','LHC 304'),
(NULL, @sec3c,'Thursday','11:05','12:00',3,'MATHS','CS31','LHC 304'),
(NULL, @sec3c,'Thursday','12:00','12:55',4,'OOP','CS34','LHC 304'),
(NULL, @sec3c,'Thursday','13:45','14:40',5,'DMS','CS35','LHC 304');

-- Friday
INSERT INTO timetable VALUES
(NULL, @sec3c,'Friday','09:00','09:55',1,'DS LAB','CSL36','CSE LAB1'),
(NULL, @sec3c,'Friday','09:55','10:50',2,'DS LAB','CSL36','CSE LAB1'),
(NULL, @sec3c,'Friday','11:05','12:00',3,'DMS','CS35','LHC 304'),
(NULL, @sec3c,'Friday','12:00','12:55',4,'MATHS','CS31','LHC 304');

-- Saturday
INSERT INTO timetable VALUES
(NULL, @sec3c,'Saturday','09:00','09:55',1,'DS','CS33','LHC 304'),
(NULL, @sec3c,'Saturday','09:55','10:50',2,'UHV','UHV38','LHC 304');

-- -----------------------------------------
-- INSERT TIMETABLE FOR 3D
-- -----------------------------------------

INSERT INTO timetable VALUES
(NULL, @sec3d,'Monday','09:00','09:55',1,'DS','CS33','LHC 305'),
(NULL, @sec3d,'Monday','09:55','10:50',2,'OOP','CS34','LHC 305'),
(NULL, @sec3d,'Monday','11:05','12:00',3,'DMS','CS35','LHC 305'),
(NULL, @sec3d,'Monday','12:00','12:55',4,'DD&CO','CS32','LHC 305'),
(NULL, @sec3d,'Monday','13:45','14:40',5,'MATHS','CS31','LHC 305'),
(NULL, @sec3d,'Monday','14:40','15:35',6,'AEC','CSAEC310','CSE LAB1');

-- Tuesday
INSERT INTO timetable VALUES
(NULL, @sec3d,'Tuesday','09:00','09:55',1,'OOP LAB','CSL37','CSE LAB1'),
(NULL, @sec3d,'Tuesday','09:55','10:50',2,'OOP LAB','CSL37','CSE LAB1'),
(NULL, @sec3d,'Tuesday','11:05','12:00',3,'MATHS','CS31','LHC 305'),
(NULL, @sec3d,'Tuesday','12:00','12:55',4,'DS','CS33','LHC 305');

-- Wednesday
INSERT INTO timetable VALUES
(NULL, @sec3d,'Wednesday','09:00','09:55',1,'DD&CO','CS32','LHC 305'),
(NULL, @sec3d,'Wednesday','09:55','10:50',2,'OOP','CS34','LHC 305'),
(NULL, @sec3d,'Wednesday','11:05','12:00',3,'MATHS TUT','CS31TUT','LHC 305'),
(NULL, @sec3d,'Wednesday','12:00','12:55',4,'MATHS TUT','CS31TUT','LHC 305'),
(NULL, @sec3d,'Wednesday','13:45','14:40',5,'DMS TUT','CS35TUT','LHC 305'),
(NULL, @sec3d,'Wednesday','14:40','15:35',6,'DMS TUT','CS35TUT','LHC 305');

-- Thursday
INSERT INTO timetable VALUES
(NULL, @sec3d,'Thursday','09:00','09:55',1,'DD&CO','CS32','LHC 305'),
(NULL, @sec3d,'Thursday','09:55','10:50',2,'DS','CS33','LHC 305'),
(NULL, @sec3d,'Thursday','11:05','12:00',3,'DS LAB','CSL36','CSE LAB1'),
(NULL, @sec3d,'Thursday','12:00','12:55',4,'DS LAB','CSL36','CSE LAB1'),
(NULL, @sec3d,'Thursday','13:45','14:40',5,'UHV','UHV38','LHC 305');

-- Friday
INSERT INTO timetable VALUES
(NULL, @sec3d,'Friday','09:00','09:55',1,'MATHS','CS31','LHC 305'),
(NULL, @sec3d,'Friday','09:55','10:50',2,'DMS','CS35','LHC 305'),
(NULL, @sec3d,'Friday','11:05','12:00',3,'OOP','CS34','LHC 305'),
(NULL, @sec3d,'Friday','12:00','12:55',4,'UHV','UHV38','LHC 305');

-- Saturday
INSERT INTO timetable VALUES
(NULL, @sec3d,'Saturday','09:00','09:55',1,'DD&CO LAB','CS32','CSE LAB4'),
(NULL, @sec3d,'Saturday','09:55','10:50',2,'DD&CO LAB','CS32','CSE LAB4');

-- -----------------------------------------
-- END OF FILE
-- -----------------------------------------

INSERT INTO semesters (name) VALUES ('5');

INSERT INTO sections (semester_id, section_name, room)
SELECT id, '5A', 'LHC 206' FROM semesters WHERE name='5';

INSERT INTO sections (semester_id, section_name, room)
SELECT id, '5B', 'LHC 207' FROM semesters WHERE name='5';

INSERT INTO sections (semester_id, section_name, room)
SELECT id, '5C', 'LHC 208' FROM semesters WHERE name='5';

INSERT INTO sections (semester_id, section_name, room)
SELECT id, '5D', 'LHC 211' FROM semesters WHERE name='5';

INSERT INTO courses (course_code, course_name) VALUES
('CS51', 'SE&M'),
('CS52', 'AI&ML'),
('CS53', 'DBS'),
('CS54', 'OS'),
('CSE555', 'CNS'),
('CSE551', 'SP'),
('CSL56', 'DBS LAB'),
('CSL57', 'FSD LAB'),
('AL58', 'RM&IPR'),
('CSAEC10', 'AEC - GIT'),
('HS510', 'EVS');

INSERT INTO faculty (faculty_name, short_code) VALUES
('Darshana A Naik', 'DN'),
('Dr S Rajarajeshwari', 'SRR'),
('Dr Sushma B', 'SB'),
('Dr Sangeetha V', 'SV'),
('Nandini S B', 'NSB'),
('Dr Sangeetha V', 'SV'),
('Soumya CS', 'SCS'),
('Dr Shilpa S Chaudhari', 'SSC'),
('Dr Dayananda R B', 'DRB'),
('Akshatha Kamath', 'AKK'),
('Brunda G', 'BG'),
('Dr B Suguna Rao', 'BSR'),
('Jamuna S Murthy', 'JSM'),
('Dr Parkavi A', 'APK'),
('Priya K', 'PK'),
('Uzma Sulthana', 'US'),
('Dr Nagashree B', 'NB'),
('Pradeep Kumar D', 'DPK'),
('Veena G S', 'VGS'),
('Dr Addagada Lavanya', 'AL'),
('Dr Chandrika Prasad', 'CP'),
('MG', 'MG'),
('JGR', 'JGR'),
('ASB', 'ASB'),
('RDF-SHM', 'RDF-SHM');

SET @sec5a = (SELECT id FROM sections WHERE section_name='5A');
SET @sec5b = (SELECT id FROM sections WHERE section_name='5B');
SET @sec5c = (SELECT id FROM sections WHERE section_name='5C');
SET @sec5d = (SELECT id FROM sections WHERE section_name='5D');

-- Monday
INSERT INTO timetable VALUES
(NULL,@sec5a,'Monday','09:00','09:55',1,'OS','CS54','LHC 206'),
(NULL,@sec5a,'Monday','09:55','10:50',2,'AIML','CS52','LHC 206'),
(NULL,@sec5a,'Monday','11:05','12:00',3,'CNS/SP','CSE555/CSE551','LHC 206'),
(NULL,@sec5a,'Monday','12:00','12:55',4,'SE','CS51','LHC 206'),
(NULL,@sec5a,'Monday','13:45','14:40',5,'FSD LAB','CSL57','CSE LAB3'),
(NULL,@sec5a,'Monday','14:40','15:35',6,'FSD LAB','CSL57','CSE LAB3'),
(NULL,@sec5a,'Monday','15:35','16:30',7,'EVS','HS510','LHC 206');

-- Tuesday
INSERT INTO timetable VALUES
(NULL,@sec5a,'Tuesday','09:00','09:55',1,'SE','CS51','LHC 206'),
(NULL,@sec5a,'Tuesday','09:55','10:50',2,'OS','CS54','LHC 206'),
(NULL,@sec5a,'Tuesday','11:05','12:00',3,'DBS LAB','CSL56','CSE LAB2'),
(NULL,@sec5a,'Tuesday','12:00','12:55',4,'DBS LAB','CSL56','CSE LAB2'),
(NULL,@sec5a,'Tuesday','13:45','14:40',5,'CNS/SP','CSE555/CSE551','LHC 206'),
(NULL,@sec5a,'Tuesday','14:40','15:35',6,'RM&IPR','AL58','LHC 206'),
(NULL,@sec5a,'Tuesday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 206');

-- Wednesday
INSERT INTO timetable VALUES
(NULL,@sec5a,'Wednesday','09:00','09:55',1,'OS','CS54','LHC 206'),
(NULL,@sec5a,'Wednesday','09:55','10:50',2,'SE','CS51','LHC 206'),
(NULL,@sec5a,'Wednesday','11:05','12:00',3,'CNS/SP','CSE555/CSE551','LHC 206'),
(NULL,@sec5a,'Wednesday','12:00','12:55',4,'AEC - GIT','CSAEC10','CSE LAB2'),
(NULL,@sec5a,'Wednesday','13:45','14:40',5,'DBS TUT','CS53','LHC 206'),
(NULL,@sec5a,'Wednesday','14:40','15:35',6,'DBS TUT','CS53','LHC 206'),
(NULL,@sec5a,'Wednesday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 206');

-- Thursday
INSERT INTO timetable VALUES
(NULL,@sec5a,'Thursday','09:00','09:55',1,'DBS','CS53','LHC 206'),
(NULL,@sec5a,'Thursday','09:55','10:50',2,'OS','CS54','LHC 206'),
(NULL,@sec5a,'Thursday','11:05','12:00',3,'RM&IPR','AL58','LHC 206'),
(NULL,@sec5a,'Thursday','12:00','12:55',4,'AIML','CS52','LHC 206'),
(NULL,@sec5a,'Thursday','13:45','14:40',5,'INDUSTRY TALK','-','LHC 206'),
(NULL,@sec5a,'Thursday','14:40','15:35',6,'INDUSTRY TALK','-','LHC 206'),
(NULL,@sec5a,'Thursday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 206');

-- Friday
INSERT INTO timetable VALUES
(NULL,@sec5a,'Friday','09:00','09:55',1,'DBS','CS53','LHC 206'),
(NULL,@sec5a,'Friday','09:55','10:50',2,'RM&IPR','AL58','LHC 206'),
(NULL,@sec5a,'Friday','11:05','12:00',3,'AIML LAB','CSL57','CSE LAB2'),
(NULL,@sec5a,'Friday','12:00','12:55',4,'AIML LAB','CSL57','CSE LAB2'),
(NULL,@sec5a,'Friday','13:45','14:40',5,'PROCTOR MEETING','-','LHC 206'),
(NULL,@sec5a,'Friday','14:40','15:35',6,'PROCTOR MEETING','-','LHC 206'),
(NULL,@sec5a,'Friday','15:35','16:30',7,'PROCTOR MEETING','-','LHC 206');

-- Saturday
INSERT INTO timetable VALUES
(NULL,@sec5a,'Saturday','09:00','09:55',1,'PARTIAL DELIVERY','-','LHC 206'),
(NULL,@sec5a,'Saturday','09:55','10:50',2,'PARTIAL DELIVERY','-','LHC 206'),
(NULL,@sec5a,'Saturday','11:05','12:00',3,'INDUSTRY TALK','-','LHC 206'),
(NULL,@sec5a,'Saturday','12:00','12:55',4,'INDUSTRY TALK','-','LHC 206');

-- Monday
INSERT INTO timetable VALUES
(NULL,@sec5b,'Monday','09:00','09:55',1,'AIML','CS52','LHC 207'),
(NULL,@sec5b,'Monday','09:55','10:50',2,'SE','CS51','LHC 207'),
(NULL,@sec5b,'Monday','11:05','12:00',3,'CNS/SP','CSE555/CSE551','LHC 207'),
(NULL,@sec5b,'Monday','12:00','12:55',4,'OS','CS54','LHC 207'),
(NULL,@sec5b,'Monday','13:45','14:40',5,'DBS TUT','CS53','LHC 207'),
(NULL,@sec5b,'Monday','14:40','15:35',6,'DBS TUT','CS53','LHC 207'),
(NULL,@sec5b,'Monday','15:35','16:30',7,'EVS','HS510','LHC 207');

-- Tuesday
INSERT INTO timetable VALUES
(NULL,@sec5b,'Tuesday','09:00','09:55',1,'DBS','CS53','LHC 207'),
(NULL,@sec5b,'Tuesday','09:55','10:50',2,'RM&IPR','AL58','LHC 207'),
(NULL,@sec5b,'Tuesday','11:05','12:00',3,'SE','CS51','LHC 207'),
(NULL,@sec5b,'Tuesday','12:00','12:55',4,'AIML','CS52','LHC 207'),
(NULL,@sec5b,'Tuesday','13:45','14:40',5,'CNS/SP','CSE555/CSE551','LHC 207'),
(NULL,@sec5b,'Tuesday','14:40','15:35',6,'INDUSTRY TALK','-','LHC 207'),
(NULL,@sec5b,'Tuesday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 207');

-- Wednesday
INSERT INTO timetable VALUES
(NULL,@sec5b,'Wednesday','09:00','09:55',1,'SE','CS51','LHC 207'),
(NULL,@sec5b,'Wednesday','09:55','10:50',2,'OS','CS54','LHC 207'),
(NULL,@sec5b,'Wednesday','11:05','12:00',3,'CNS/SP','CSE555/CSE551','LHC 207'),
(NULL,@sec5b,'Wednesday','12:00','12:55',4,'RM&IPR','AL58','LHC 207'),
(NULL,@sec5b,'Wednesday','13:45','14:40',5,'AEC - GIT','CSAEC10','CSE LAB2'),
(NULL,@sec5b,'Wednesday','14:40','15:35',6,'AIML LAB','CSL57','CSE LAB2'),
(NULL,@sec5b,'Wednesday','15:35','16:30',7,'AIML LAB','CSL57','CSE LAB2');

-- Thursday
INSERT INTO timetable VALUES
(NULL,@sec5b,'Thursday','09:00','09:55',1,'OS','CS54','LHC 207'),
(NULL,@sec5b,'Thursday','09:55','10:50',2,'DBS','CS53','LHC 207'),
(NULL,@sec5b,'Thursday','11:05','12:00',3,'FSD LAB','CSL57','CSE LAB3'),
(NULL,@sec5b,'Thursday','12:00','12:55',4,'FSD LAB','CSL57','CSE LAB3'),
(NULL,@sec5b,'Thursday','13:45','14:40',5,'INDUSTRY TALK','-','LHC 207'),
(NULL,@sec5b,'Thursday','14:40','15:35',6,'INDUSTRY TALK','-','LHC 207'),
(NULL,@sec5b,'Thursday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 207');

-- Friday
INSERT INTO timetable VALUES
(NULL,@sec5b,'Friday','09:00','09:55',1,'DBS LAB','CSL56','CSE LAB2'),
(NULL,@sec5b,'Friday','09:55','10:50',2,'DBS LAB','CSL56','CSE LAB2'),
(NULL,@sec5b,'Friday','11:05','12:00',3,'OS','CS54','LHC 207'),
(NULL,@sec5b,'Friday','12:00','12:55',4,'RM&IPR','AL58','LHC 207'),
(NULL,@sec5b,'Friday','13:45','14:40',5,'PROCTOR MEETING','-','LHC 207'),
(NULL,@sec5b,'Friday','14:40','15:35',6,'PROCTOR MEETING','-','LHC 207'),
(NULL,@sec5b,'Friday','15:35','16:30',7,'PROCTOR MEETING','-','LHC 207');

-- Saturday
INSERT INTO timetable VALUES
(NULL,@sec5b,'Saturday','09:00','09:55',1,'PARTIAL DELIVERY','-','LHC 207'),
(NULL,@sec5b,'Saturday','09:55','10:50',2,'PARTIAL DELIVERY','-','LHC 207'),
(NULL,@sec5b,'Saturday','11:05','12:00',3,'INDUSTRY TALK','-','LHC 207'),
(NULL,@sec5b,'Saturday','12:00','12:55',4,'INDUSTRY TALK','-','LHC 207');

-- Monday
INSERT INTO timetable VALUES
(NULL,@sec5c,'Monday','09:00','09:55',1,'DBS LAB','CSL56','CSE LAB2'),
(NULL,@sec5c,'Monday','09:55','10:50',2,'DBS LAB','CSL56','CSE LAB2'),
(NULL,@sec5c,'Monday','11:05','12:00',3,'CNS/SP','CSE555/CSE551','LHC 208'),
(NULL,@sec5c,'Monday','12:00','12:55',4,'SE','CS51','LHC 208'),
(NULL,@sec5c,'Monday','13:45','14:40',5,'AIML','CS52','LHC 208'),
(NULL,@sec5c,'Monday','14:40','15:35',6,'OS','CS54','LHC 208'),
(NULL,@sec5c,'Monday','15:35','16:30',7,'EVS','HS510','LHC 208');

-- Tuesday
INSERT INTO timetable VALUES
(NULL,@sec5c,'Tuesday','09:00','09:55',1,'DBS','CS53','LHC 208'),
(NULL,@sec5c,'Tuesday','09:55','10:50',2,'RM&IPR','AL58','LHC 208'),
(NULL,@sec5c,'Tuesday','11:05','12:00',3,'OS','CS54','LHC 208'),
(NULL,@sec5c,'Tuesday','12:00','12:55',4,'SE','CS51','LHC 208'),
(NULL,@sec5c,'Tuesday','13:45','14:40',5,'CNS/SP','CSE555/CSE551','LHC 208'),
(NULL,@sec5c,'Tuesday','14:40','15:35',6,'AEC - GIT','CSAEC10','CSE LAB3'),
(NULL,@sec5c,'Tuesday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 208');

-- Wednesday
INSERT INTO timetable VALUES
(NULL,@sec5c,'Wednesday','09:00','09:55',1,'AIML','CS52','LHC 208'),
(NULL,@sec5c,'Wednesday','09:55','10:50',2,'DBS','CS53','LHC 208'),
(NULL,@sec5c,'Wednesday','11:05','12:00',3,'CNS/SP','CSE555/CSE551','LHC 208'),
(NULL,@sec5c,'Wednesday','12:00','12:55',4,'OS','CS54','LHC 208'),
(NULL,@sec5c,'Wednesday','13:45','14:40',5,'INDUSTRY TALK','-','LHC 208'),
(NULL,@sec5c,'Wednesday','14:40','15:35',6,'INDUSTRY TALK','-','LHC 208'),
(NULL,@sec5c,'Wednesday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 208');

-- Thursday
INSERT INTO timetable VALUES
(NULL,@sec5c,'Thursday','09:00','09:55',1,'SE','CS51','LHC 208'),
(NULL,@sec5c,'Thursday','09:55','10:50',2,'RM&IPR','AL58','LHC 208'),
(NULL,@sec5c,'Thursday','11:05','12:00',3,'DBS TUT','CS53','LHC 208'),
(NULL,@sec5c,'Thursday','12:00','12:55',4,'DBS TUT','CS53','LHC 208'),
(NULL,@sec5c,'Thursday','13:45','14:40',5,'FSD LAB','CSL57','CSE LAB3'),
(NULL,@sec5c,'Thursday','14:40','15:35',6,'FSD LAB','CSL57','CSE LAB3'),
(NULL,@sec5c,'Thursday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 208');

-- Friday
INSERT INTO timetable VALUES
(NULL,@sec5c,'Friday','09:00','09:55',1,'OS','CS54','LHC 208'),
(NULL,@sec5c,'Friday','09:55','10:50',2,'RM&IPR','AL58','LHC 208'),
(NULL,@sec5c,'Friday','11:05','12:00',3,'AIML LAB','CSL57','CSE LAB1'),
(NULL,@sec5c,'Friday','12:00','12:55',4,'AIML LAB','CSL57','CSE LAB1'),
(NULL,@sec5c,'Friday','13:45','14:40',5,'PROCTOR MEETING','-','LHC 208'),
(NULL,@sec5c,'Friday','14:40','15:35',6,'PROCTOR MEETING','-','LHC 208'),
(NULL,@sec5c,'Friday','15:35','16:30',7,'PROCTOR MEETING','-','LHC 208');

-- Saturday
INSERT INTO timetable VALUES
(NULL,@sec5c,'Saturday','09:00','09:55',1,'PARTIAL DELIVERY','-','LHC 208'),
(NULL,@sec5c,'Saturday','09:55','10:50',2,'PARTIAL DELIVERY','-','LHC 208'),
(NULL,@sec5c,'Saturday','11:05','12:00',3,'INDUSTRY TALK','-','LHC 208'),
(NULL,@sec5c,'Saturday','12:00','12:55',4,'INDUSTRY TALK','-','LHC 208');

-- Monday
INSERT INTO timetable VALUES
(NULL,@sec5d,'Monday','09:00','09:55',1,'RM&IPR','AL58','LHC 211'),
(NULL,@sec5d,'Monday','09:55','10:50',2,'SE','CS51','LHC 211'),
(NULL,@sec5d,'Monday','11:05','12:00',3,'CNS/SP','CSE555/CSE551','LHC 211'),
(NULL,@sec5d,'Monday','12:00','12:55',4,'OS','CS54','LHC 211'),
(NULL,@sec5d,'Monday','13:45','14:40',5,'DBS LAB','CSL56','CSE LAB2'),
(NULL,@sec5d,'Monday','14:40','15:35',6,'DBS LAB','CSL56','CSE LAB2'),
(NULL,@sec5d,'Monday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 211');

-- Tuesday
INSERT INTO timetable VALUES
(NULL,@sec5d,'Tuesday','09:00','09:55',1,'AIML','CS52','LHC 211'),
(NULL,@sec5d,'Tuesday','09:55','10:50',2,'OS','CS54','LHC 211'),
(NULL,@sec5d,'Tuesday','11:05','12:00',3,'SE','CS51','LHC 211'),
(NULL,@sec5d,'Tuesday','12:00','12:55',4,'RM&IPR','AL58','LHC 211'),
(NULL,@sec5d,'Tuesday','13:45','14:40',5,'CNS/SP','CSE555/CSE551','LHC 211'),
(NULL,@sec5d,'Tuesday','14:40','15:35',6,'AEC - GIT','CSAEC10','CSE LAB3'),
(NULL,@sec5d,'Tuesday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 211');

-- Wednesday
INSERT INTO timetable VALUES
(NULL,@sec5d,'Wednesday','09:00','09:55',1,'DBS','CS53','LHC 211'),
(NULL,@sec5d,'Wednesday','09:55','10:50',2,'AIML','CS52','LHC 211'),
(NULL,@sec5d,'Wednesday','11:05','12:00',3,'CNS/SP','CSE555/CSE551','LHC 211'),
(NULL,@sec5d,'Wednesday','12:00','12:55',4,'AEC - GIT','CSAEC10','CSE LAB1'),
(NULL,@sec5d,'Wednesday','13:45','14:40',5,'OS','CS54','LHC 211'),
(NULL,@sec5d,'Wednesday','14:40','15:35',6,'INDUSTRY TALK','-','LHC 211'),
(NULL,@sec5d,'Wednesday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 211');

-- Thursday
INSERT INTO timetable VALUES
(NULL,@sec5d,'Thursday','09:00','09:55',1,'OS','CS54','LHC 211'),
(NULL,@sec5d,'Thursday','09:55','10:50',2,'DBS','CS53','LHC 211'),
(NULL,@sec5d,'Thursday','11:05','12:00',3,'AIML LAB','CSL57','CSE LAB2'),
(NULL,@sec5d,'Thursday','12:00','12:55',4,'AIML LAB','CSL57','CSE LAB2'),
(NULL,@sec5d,'Thursday','13:45','14:40',5,'FSD LAB','CSL57','CSE LAB4'),
(NULL,@sec5d,'Thursday','14:40','15:35',6,'FSD LAB','CSL57','CSE LAB4'),
(NULL,@sec5d,'Thursday','15:35','16:30',7,'INDUSTRY TALK','-','LHC 211');

-- Friday
INSERT INTO timetable VALUES
(NULL,@sec5d,'Friday','09:00','09:55',1,'SE','CS51','LHC 211'),
(NULL,@sec5d,'Friday','09:55','10:50',2,'RM&IPR','AL58','LHC 211'),
(NULL,@sec5d,'Friday','11:05','12:00',3,'DBS TUT','CS53','LHC 211'),
(NULL,@sec5d,'Friday','12:00','12:55',4,'DBS TUT','CS53','LHC 211'),
(NULL,@sec5d,'Friday','13:45','14:40',5,'PROCTOR MEETING','-','LHC 211'),
(NULL,@sec5d,'Friday','14:40','15:35',6,'PROCTOR MEETING','-','LHC 211'),
(NULL,@sec5d,'Friday','15:35','16:30',7,'PROCTOR MEETING','-','LHC 211');

-- Saturday
INSERT INTO timetable VALUES
(NULL,@sec5d,'Saturday','09:00','09:55',1,'PARTIAL DELIVERY','-','LHC 211'),
(NULL,@sec5d,'Saturday','09:55','10:50',2,'PARTIAL DELIVERY','-','LHC 211'),
(NULL,@sec5d,'Saturday','11:05','12:00',3,'INDUSTRY TALK','-','LHC 211'),
(NULL,@sec5d,'Saturday','12:00','12:55',4,'INDUSTRY TALK','-','LHC 211');

INSERT INTO semesters (name) VALUES ('7');

INSERT INTO sections (semester_id, section_name, room)
SELECT id, '7A', 'ESB 125' FROM semesters WHERE name='7';

INSERT INTO sections (semester_id, section_name, room)
SELECT id, '7B', 'ESB 223' FROM semesters WHERE name='7';

INSERT INTO courses (course_code, course_name) VALUES
('CS71','CD'),
('CS72','MAP'),
('CSE734','SAN'),
('CS0E10','BIG DATA'),
('CSL74','MICROSERVICES LAB'),
('CSL75','SKILL ENHANCEMENT LAB/TUT');

INSERT INTO faculty (faculty_name, short_code) VALUES
('Vishwachetan D','VCD'),
('Dr Mallegowda M','MG'),
('Brunda G','BG'),
('Dr Ganeshayya Shidaganti','GIS'),
('JGR','JGR'),
('Dr Jamuna S Murthy','JSM'),
('Dr Monica R Mundada','MRC'),
('Dr Sangeetha V','SV');

SET @sec7a = (SELECT id FROM sections WHERE section_name='7A');
SET @sec7b = (SELECT id FROM sections WHERE section_name='7B');

-- Monday
INSERT INTO timetable VALUES
(NULL,@sec7a,'Monday','09:00','09:55',1,'MAP','CS72','ESB 125'),
(NULL,@sec7a,'Monday','09:55','10:50',2,'SAN','CSE734','ESB 125'),
(NULL,@sec7a,'Monday','11:05','12:00',3,'MICROSERVICES LAB','CSL74','CSE LAB3'),
(NULL,@sec7a,'Monday','12:00','12:55',4,'MICROSERVICES LAB','CSL74','CSE LAB3'),
(NULL,@sec7a,'Monday','13:45','14:40',5,'OE',NULL,'ESB 125'),
(NULL,@sec7a,'Monday','14:40','15:35',6,'CD','CS71','ESB 125'),
(NULL,@sec7a,'Monday','15:35','16:30',7,'INDUSTRY TALK',NULL,'ESB 125');

-- Tuesday
INSERT INTO timetable VALUES
(NULL,@sec7a,'Tuesday','09:00','09:55',1,'SKILL ENHANCEMENT TUT','CSL75','CSE LAB4'),
(NULL,@sec7a,'Tuesday','09:55','10:50',2,'SKILL ENHANCEMENT TUT','CSL75','CSE LAB4'),
(NULL,@sec7a,'Tuesday','11:05','12:00',3,'MAP TUT','CS72','CSE LAB3'),
(NULL,@sec7a,'Tuesday','12:00','12:55',4,'MAP TUT','CS72','CSE LAB3'),
(NULL,@sec7a,'Tuesday','13:45','14:40',5,'OE',NULL,'ESB 125'),
(NULL,@sec7a,'Tuesday','14:40','15:35',6,'CD','CS71','ESB 125'),
(NULL,@sec7a,'Tuesday','15:35','16:30',7,'INDUSTRY TALK',NULL,'ESB 125');

-- Wednesday
INSERT INTO timetable VALUES
(NULL,@sec7a,'Wednesday','09:00','09:55',1,'CD LAB','CSL74','CSE LAB3'),
(NULL,@sec7a,'Wednesday','09:55','10:50',2,'CD LAB','CSL74','CSE LAB3'),
(NULL,@sec7a,'Wednesday','11:05','12:00',3,'SKILL ENHANCEMENT LAB','CSL75','CSE LAB3'),
(NULL,@sec7a,'Wednesday','12:00','12:55',4,'SKILL ENHANCEMENT LAB','CSL75','CSE LAB3'),
(NULL,@sec7a,'Wednesday','13:45','14:40',5,'OE',NULL,'ESB 125'),
(NULL,@sec7a,'Wednesday','14:40','15:35',6,'INDUSTRY TALK',NULL,'ESB 125'),
(NULL,@sec7a,'Wednesday','15:35','16:30',7,'INDUSTRY TALK',NULL,'ESB 125');

-- Thursday
INSERT INTO timetable VALUES
(NULL,@sec7a,'Thursday','09:00','09:55',1,'SAN','CSE734','ESB 125'),
(NULL,@sec7a,'Thursday','09:55','10:50',2,'MAP','CS72','ESB 125'),
(NULL,@sec7a,'Thursday','11:05','12:00',3,'SAN','CSE734','ESB 125'),
(NULL,@sec7a,'Thursday','12:00','12:55',4,'CD','CS71','ESB 125'),
(NULL,@sec7a,'Thursday','13:45','14:40',5,'INDUSTRY TALK',NULL,'ESB 125'),
(NULL,@sec7a,'Thursday','14:40','15:35',6,'INDUSTRY TALK',NULL,'ESB 125'),
(NULL,@sec7a,'Thursday','15:35','16:30',7,'INDUSTRY TALK',NULL,'ESB 125');

-- Monday
INSERT INTO timetable VALUES
(NULL,@sec7b,'Monday','09:00','09:55',1,'SKILL ENHANCEMENT TUT','CSL75','CSE LAB3'),
(NULL,@sec7b,'Monday','09:55','10:50',2,'SKILL ENHANCEMENT TUT','CSL75','CSE LAB3'),
(NULL,@sec7b,'Monday','11:05','12:00',3,'MAP','CS72','ESB 223'),
(NULL,@sec7b,'Monday','12:00','12:55',4,'CD','CS71','ESB 223'),
(NULL,@sec7b,'Monday','13:45','14:40',5,'OE',NULL,'ESB 223'),
(NULL,@sec7b,'Monday','14:40','15:35',6,'INDUSTRY TALK',NULL,'ESB 223'),
(NULL,@sec7b,'Monday','15:35','16:30',7,'INDUSTRY TALK',NULL,'ESB 223');

-- Tuesday
INSERT INTO timetable VALUES
(NULL,@sec7b,'Tuesday','09:00','09:55',1,'MICROSERVICES LAB','CSL74','CSE LAB3'),
(NULL,@sec7b,'Tuesday','09:55','10:50',2,'MICROSERVICES LAB','CSL74','CSE LAB3'),
(NULL,@sec7b,'Tuesday','11:05','12:00',3,'SAN','CSE734','ESB 223'),
(NULL,@sec7b,'Tuesday','12:00','12:55',4,'CD','CS71','ESB 223'),
(NULL,@sec7b,'Tuesday','13:45','14:40',5,'OE',NULL,'ESB 223'),
(NULL,@sec7b,'Tuesday','14:40','15:35',6,'INDUSTRY TALK',NULL,'ESB 223'),
(NULL,@sec7b,'Tuesday','15:35','16:30',7,'INDUSTRY TALK',NULL,'ESB 223');

-- Wednesday
INSERT INTO timetable VALUES
(NULL,@sec7b,'Wednesday','09:00','09:55',1,'MAP TUT','CS72','CSE LAB4'),
(NULL,@sec7b,'Wednesday','09:55','10:50',2,'MAP TUT','CS72','CSE LAB4'),
(NULL,@sec7b,'Wednesday','11:05','12:00',3,'SAN','CSE734','ESB 223'),
(NULL,@sec7b,'Wednesday','12:00','12:55',4,'CD','CS71','ESB 223'),
(NULL,@sec7b,'Wednesday','13:45','14:40',5,'OE',NULL,'ESB 223'),
(NULL,@sec7b,'Wednesday','14:40','15:35',6,'SKILL ENHANCEMENT LAB','CSL75','CSE LAB3'),
(NULL,@sec7b,'Wednesday','15:35','16:30',7,'SKILL ENHANCEMENT LAB','CSL75','CSE LAB3');

-- Thursday
INSERT INTO timetable VALUES
(NULL,@sec7b,'Thursday','09:00','09:55',1,'CD LAB','CSL74','PG LAB 1&2'),
(NULL,@sec7b,'Thursday','09:55','10:50',2,'CD LAB','CSL74','PG LAB 1&2'),
(NULL,@sec7b,'Thursday','11:05','12:00',3,'SAN','CSE734','ESB 223'),
(NULL,@sec7b,'Thursday','12:00','12:55',4,'MAP','CS72','ESB 223'),
(NULL,@sec7b,'Thursday','13:45','14:40',5,'INDUSTRY TALK',NULL,'ESB 223'),
(NULL,@sec7b,'Thursday','14:40','15:35',6,'INDUSTRY TALK',NULL,'ESB 223'),
(NULL,@sec7b,'Thursday','15:35','16:30',7,'INDUSTRY TALK',NULL,'ESB 223');
