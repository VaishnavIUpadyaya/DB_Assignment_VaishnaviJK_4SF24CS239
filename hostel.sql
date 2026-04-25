CREATE TABLE Hostel (
    hostel_id   INTEGER PRIMARY KEY,   
    name        TEXT NOT NULL,
    location    TEXT NOT NULL
);
 
CREATE TABLE Warden (
    warden_id   INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    phone       TEXT,
    hostel_id   INTEGER NOT NULL,
    FOREIGN KEY (hostel_id) REFERENCES Hostel(hostel_id)
);
CREATE TABLE Room (
    room_id     INTEGER PRIMARY KEY,
    room_number TEXT NOT NULL,
    capacity    INTEGER NOT NULL,
    hostel_id   INTEGER NOT NULL,
    FOREIGN KEY (hostel_id) REFERENCES Hostel(hostel_id)
);
 
CREATE TABLE Student (
    student_id  INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    email       TEXT UNIQUE NOT NULL
);
CREATE TABLE Student_Phone (
    id          INTEGER PRIMARY KEY,
    student_id  INTEGER NOT NULL,
    phone       TEXT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);
CREATE TABLE Room_Assignment (
    assignment_id   INTEGER PRIMARY KEY,
    student_id      INTEGER NOT NULL,
    room_id         INTEGER NOT NULL,
    assigned_date   TEXT NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (room_id)    REFERENCES Room(room_id)
);
CREATE TABLE Maintenance_Staff (
    staff_id    INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    phone       TEXT
);
 
CREATE TABLE Complaint (
    complaint_id    INTEGER PRIMARY KEY,
    student_id      INTEGER NOT NULL,
    description     TEXT NOT NULL,
    status          TEXT DEFAULT 'Open',
    created_at      TEXT DEFAULT (datetime('now')),
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);
CREATE TABLE Complaint_Assignment (
    id              INTEGER PRIMARY KEY,
    complaint_id    INTEGER NOT NULL,
    staff_id        INTEGER NOT NULL,
    assigned_at     TEXT DEFAULT (datetime('now')),
    FOREIGN KEY (complaint_id) REFERENCES Complaint(complaint_id),
    FOREIGN KEY (staff_id)     REFERENCES Maintenance_Staff(staff_id)
);

INSERT INTO Hostel (name, location) VALUES
    ('Hostel A',  'North Campus'),
    ('Hostel B', 'South Campus'),
    ('Hostel C',      'East Campus'),
    ('Hostel D', 'West Campus'),
    ('Hostel E',       'North Campus'),
    ('Hostel F',       'South Campus'),
    ('Hostel G',     'East Campus'),
    ('Hostel H',        'West Campus'),
    ('Hostel I',        'Central Campus'),
    ('Hostel J',   'Central Campus');
 
INSERT INTO Warden (name, phone, hostel_id) VALUES
    ('Mr. Ramesh Kumar', '9900001111', 1),
    ('Ms. Priya Nair',   '9900002222', 2),
    ('Mr. Sunil Rao',      '9900003333', 3),
    ('Ms. Kavitha Menon',  '9900004444', 1),
    ('Mr. Deepak Joshi',   '9900005555', 4),
    ('Ms. Anita Sharma',   '9900006666', 5),
    ('Mr. Rajan Pillai',   '9900007777', 6),
    ('Ms. Usha Verma',     '9900008888', 7),
    ('Mr. Harish Nair',    '9900009999', 8),
    ('Ms. Leela Bose',     '9900010000', 9);
 
INSERT INTO Room (room_number, capacity, hostel_id) VALUES
  ('101', 2, 1),
    ('102', 3, 1),
    ('103', 2, 1),
    ('201', 2, 2),
    ('202', 3, 2),
    ('203', 2, 2),
    ('301', 2, 3),
    ('302', 3, 3),
    ('401', 2, 4),
    ('402', 2, 4),
    ('501', 3, 5),
    ('601', 2, 6);
 
INSERT INTO Student (name, email) VALUES
     ('Arjun Mehta',     'arjun@uni.edu'),
    ('Sneha Rao',       'sneha@uni.edu'),
    ('Vikram Singh',    'vikram@uni.edu'),
    ('Aisha Khan',      'aisha@uni.edu'),
    ('Rohan Sharma',    'rohan@uni.edu'),
    ('Divya Pillai',    'divya@uni.edu'),
    ('Karthik Iyer',    'karthik@uni.edu'),
    ('Meera Nambiar',   'meera@uni.edu'),
    ('Anand Bose',      'anand@uni.edu'),
    ('Pooja Reddy',     'pooja@uni.edu'),
    ('Suresh Gupta',    'suresh@uni.edu'),
    ('Lakshmi Varma',   'lakshmi@uni.edu');
 
INSERT INTO Student_Phone (student_id, phone) VALUES
   (1,  '8800001111'),
    (1,  '8800001112'),
    (2,  '8800002222'),
    (3,  '8800003333'),
    (4,  '8800004444'),
    (5,  '8800005555'),
    (6,  '8800006666'),
    (7,  '8800007777'),
    (8,  '8800008888'),
    (9,  '8800009999'),
    (10, '8800010000'),
    (11, '8800011111'),
    (12, '8800012222');
 
INSERT INTO Room_Assignment (student_id, room_id, assigned_date) VALUES
     (1,  1, '2024-07-01'),
    (2,  1, '2024-07-01'),
    (3,  2, '2024-07-02'),
    (4,  3, '2024-07-02'),
    (5,  4, '2024-07-03'),
    (6,  4, '2024-07-03'),
    (7,  5, '2024-07-04'),
    (8,  6, '2024-07-04'),
    (9,  7, '2024-07-05'),
    (10, 7, '2024-07-05'),
    (11, 8, '2024-07-06'),
    (12, 2, '2024-07-06');

INSERT INTO Maintenance_Staff (name, phone) VALUES
   ('Suresh Plumber',      '7700001111'),
    ('Ravi Electrician',    '7700002222'),
    ('Mohan Carpenter',     '7700003333'),
    ('Deepak Cleaner',      '7700004444'),
    ('Ganesh Painter',      '7700005555'),
    ('Vijay Technician',    '7700006666'),
    ('Arun Mason',          '7700007777'),
    ('Balu HVAC',           '7700008888'),
    ('Chetan Security',     '7700009999'),
    ('Dinesh Gardener',     '7700010000');
 
INSERT INTO Complaint (student_id, description, status, created_at) VALUES
   (1,  'Water leakage in bathroom',     'Open',        '2024-09-01 09:00:00'),
    (2,  'Fan not working in room',       'In Progress', '2024-09-02 10:30:00'),
    (3,  'Broken window latch',           'Resolved',    '2024-09-03 08:00:00'),
    (4,  'Clogged drain in corridor',     'Open',        '2024-09-04 11:00:00'),
    (5,  'Flickering tube light',         'In Progress', '2024-09-05 14:00:00'),
    (6,  'Door lock broken',              'Open',        '2024-09-06 09:30:00'),
    (7,  'Pest infestation in room 205',  'Resolved',    '2024-09-07 08:00:00'),
    (8,  'Hot water not working',         'Open',        '2024-09-08 07:00:00'),
    (9,  'Wardrobe hinge broken',         'In Progress', '2024-09-09 13:00:00'),
    (10, 'Noisy exhaust fan',             'Resolved',    '2024-09-10 16:00:00'),
    (11, 'Leaking roof during rain',      'Open',        '2024-09-11 08:30:00'),
    (12, 'Switchboard sparking',          'In Progress', '2024-09-12 10:00:00');

INSERT INTO Complaint_Assignment (complaint_id, staff_id, assigned_at) VALUES
  (1,  1, '2024-09-01 11:00:00'),
    (2,  2, '2024-09-02 12:00:00'),
    (3,  1, '2024-09-03 09:00:00'),
    (4,  1, '2024-09-04 13:00:00'),
    (5,  2, '2024-09-05 15:00:00'),
    (6,  3, '2024-09-06 10:00:00'),
    (7,  4, '2024-09-07 09:00:00'),
    (8,  1, '2024-09-08 08:00:00'),
    (9,  3, '2024-09-09 14:00:00'),
    (10, 2, '2024-09-10 17:00:00'),
    (11, 1, '2024-09-11 09:00:00'),
    (12, 2, '2024-09-12 11:00:00');

SELECT
    s.student_id,
    s.name            AS student_name,
    r.room_number,
    r.capacity,
    h.name            AS hostel_name,
    h.location,
    ra.assigned_date
FROM Student s
JOIN Room_Assignment ra ON s.student_id = ra.student_id
JOIN Room r             ON ra.room_id   = r.room_id
JOIN Hostel h           ON r.hostel_id  = h.hostel_id
ORDER BY h.name, r.room_number;


SELECT
    c.complaint_id,
    s.name          AS student_name,
    c.description,
    c.status,
    COALESCE(m.name, 'Not Yet Assigned') AS assigned_staff,
    ca.assigned_at
FROM Complaint c
JOIN Student s                    ON c.student_id   = s.student_id
LEFT JOIN Complaint_Assignment ca ON c.complaint_id = ca.complaint_id
LEFT JOIN Maintenance_Staff m     ON ca.staff_id    = m.staff_id
ORDER BY c.created_at DESC;


SELECT
    w.name      AS warden_name,
    w.phone     AS warden_phone,
    h.name      AS hostel_name,
    h.location
FROM Warden w
JOIN Hostel h ON w.hostel_id = h.hostel_id
ORDER BY h.name;


SELECT
    s.student_id,
    s.name,
    s.email,
    sp.phone
FROM Student s
JOIN Student_Phone sp ON s.student_id = sp.student_id
ORDER BY s.name;


SELECT
    h.name               AS hostel,
    r.room_number,
    r.capacity,
    COUNT(ra.student_id) AS students_assigned,
    (r.capacity - COUNT(ra.student_id)) AS vacant_slots
FROM Room r
JOIN Hostel h              ON r.hostel_id = h.hostel_id
LEFT JOIN Room_Assignment ra ON r.room_id = ra.room_id
GROUP BY r.room_id, h.name, r.room_number, r.capacity
ORDER BY h.name, r.room_number;


SELECT
    c.complaint_id,
    s.name        AS student_name,
    c.description,
    c.created_at
FROM Complaint c
JOIN Student s ON c.student_id = s.student_id
WHERE c.status = 'Open'
ORDER BY c.created_at;


SELECT
    s.student_id,
    s.name              AS student_name,
    COUNT(c.complaint_id) AS total_complaints
FROM Student s
LEFT JOIN Complaint c ON s.student_id = c.student_id
GROUP BY s.student_id, s.name
ORDER BY total_complaints DESC;


SELECT
    m.staff_id,
    m.name           AS staff_name,
    COUNT(ca.id)     AS complaints_handled,
    SUM(CASE WHEN c.status = 'Resolved' THEN 1 ELSE 0 END) AS resolved_count,
    SUM(CASE WHEN c.status = 'Open' THEN 1 ELSE 0 END)     AS open_count
FROM Maintenance_Staff m
LEFT JOIN Complaint_Assignment ca ON m.staff_id    = ca.staff_id
LEFT JOIN Complaint c             ON ca.complaint_id = c.complaint_id
GROUP BY m.staff_id, m.name
ORDER BY complaints_handled DESC;
