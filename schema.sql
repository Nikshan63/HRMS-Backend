-- ============================================================
-- NextGen HRMS — Training Module
-- PostgreSQL Database Schema
-- Government of Tripura
-- ============================================================

-- Create database (run this separately if needed)
-- CREATE DATABASE hrmsdb;

-- ============================================================
-- TABLE: department
-- ============================================================
CREATE TABLE IF NOT EXISTS department (
    department_id   SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE
);

-- ============================================================
-- TABLE: employee
-- ============================================================
CREATE TABLE IF NOT EXISTS employee (
    employee_id   VARCHAR(50) PRIMARY KEY,
    employee_name VARCHAR(255) NOT NULL,
    department_id INT REFERENCES department(department_id) ON DELETE SET NULL
);

-- ============================================================
-- TABLE: training_module
-- ============================================================
CREATE TABLE IF NOT EXISTS training_module (
    module_id     SERIAL PRIMARY KEY,
    module_name   VARCHAR(255) NOT NULL,
    training_type VARCHAR(100) NOT NULL
);

-- ============================================================
-- TABLE: training_record
-- ============================================================
CREATE TABLE IF NOT EXISTS training_record (
    record_id          SERIAL PRIMARY KEY,
    employee_id        VARCHAR(50) REFERENCES employee(employee_id) ON DELETE CASCADE,
    module_id          INT REFERENCES training_module(module_id) ON DELETE CASCADE,
    instructor_name    VARCHAR(255),
    status             VARCHAR(50) NOT NULL DEFAULT 'In Progress',
    issue_date         DATE,
    remarks            TEXT,
    certificate_number VARCHAR(255) UNIQUE,
    file_name          VARCHAR(255),
    file_type          VARCHAR(100),
    file_path          VARCHAR(500),
    uploaded_at        TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- INDEXES — for faster queries
-- ============================================================
CREATE INDEX IF NOT EXISTS idx_training_record_employee ON training_record(employee_id);
CREATE INDEX IF NOT EXISTS idx_training_record_status   ON training_record(status);
CREATE INDEX IF NOT EXISTS idx_employee_department      ON employee(department_id);

-- ============================================================
-- SEED DATA — Departments
-- ============================================================
INSERT INTO department (department_name) VALUES
    ('Finance Department'),
    ('Health & Family Welfare'),
    ('Agriculture & Farmers Welfare'),
    ('Public Works Department'),
    ('Education Department'),
    ('Home Department'),
    ('Tourism Department'),
    ('IT & e-Governance'),
    ('Revenue Department'),
    ('Social Welfare & Social Education'),
    ('Power Department'),
    ('Rural Development Department')
ON CONFLICT (department_name) DO NOTHING;

-- ============================================================
-- SEED DATA — Training Modules
-- ============================================================
INSERT INTO training_module (module_name, training_type) VALUES
    ('Cyber Security Awareness',   'Online'),
    ('Data Privacy Compliance',    'Workshop'),
    ('e-Procurement & GeM',        'Offline / Classroom'),
    ('RTI Act Compliance',         'Seminar'),
    ('Service Rules & Conduct',    'Offline / Classroom'),
    ('Financial Management',       'Online'),
    ('Leadership & Governance',    'Workshop'),
    ('Digital Literacy Programme', 'Online')
ON CONFLICT DO NOTHING;

-- ============================================================
-- SEED DATA — Employees
-- ============================================================
INSERT INTO employee (employee_id, employee_name, department_id) VALUES
    ('TR-030316', 'Bikas Debbarma',         (SELECT department_id FROM department WHERE department_name = 'Finance Department')),
    ('TR-064617', 'Purnima Reang',           (SELECT department_id FROM department WHERE department_name = 'Health & Family Welfare')),
    ('TR-074163', 'Subal Chandra Tripura',   (SELECT department_id FROM department WHERE department_name = 'IT & e-Governance')),
    ('TR-051284', 'Rina Chakma',             (SELECT department_id FROM department WHERE department_name = 'Education Department')),
    ('TR-039471', 'Pradip Kumar Jamatia',    (SELECT department_id FROM department WHERE department_name = 'Rural Development Department')),
    ('TR-086320', 'Sumitra Devi Koloi',      (SELECT department_id FROM department WHERE department_name = 'Social Welfare & Social Education')),
    ('TR-022956', 'Debajit Bhowmik',         (SELECT department_id FROM department WHERE department_name = 'Public Works Department')),
    ('TR-068193', 'Kalpana Darlong',         (SELECT department_id FROM department WHERE department_name = 'Revenue Department')),
    ('TR-045702', 'Nirmal Tripura',          (SELECT department_id FROM department WHERE department_name = 'Tourism Department'))
ON CONFLICT (employee_id) DO NOTHING;

-- ============================================================
-- SEED DATA — Training Records
-- ============================================================
INSERT INTO training_record (employee_id, module_id, instructor_name, status, issue_date, certificate_number, remarks) VALUES
    ('TR-030316', (SELECT module_id FROM training_module WHERE module_name = 'Cyber Security Awareness'),
        'NIC Agartala Cell', 'Completed', '2026-01-12', 'TR-CS-2026-0891',
        'Secured distinction in the Cyber Security Awareness module. Recommended for advanced level training.'),

    ('TR-064617', (SELECT module_id FROM training_module WHERE module_name = 'Data Privacy Compliance'),
        'DITE Nodal Officer', 'In Progress', '2026-02-18', NULL,
        'Currently attending the second phase of the Data Privacy workshop.'),

    ('TR-074163', (SELECT module_id FROM training_module WHERE module_name = 'e-Procurement & GeM'),
        'GeM Nodal Officer', 'Completed', '2026-03-24', 'TR-EP-2026-302',
        'Acquired certification for official government procurement on the GeM portal.'),

    ('TR-051284', (SELECT module_id FROM training_module WHERE module_name = 'RTI Act Compliance'),
        'RTI Cell Agartala', 'Completed', '2026-02-05', 'TR-RTI-2026-114',
        'Demonstrated thorough understanding of RTI procedures and timelines.'),

    ('TR-039471', (SELECT module_id FROM training_module WHERE module_name = 'Financial Management'),
        'CAPART Trainer', 'Pending', NULL, NULL,
        'Enrolled but yet to commence the Financial Management online course.'),

    ('TR-086320', (SELECT module_id FROM training_module WHERE module_name = 'Leadership & Governance'),
        'LBSNAA Faculty', 'Completed', '2026-04-10', 'TR-LG-2026-228',
        'Completed leadership module with excellent feedback from the faculty.'),

    ('TR-022956', (SELECT module_id FROM training_module WHERE module_name = 'Digital Literacy Programme'),
        'CSC Academy Trainer', 'In Progress', '2026-05-01', NULL,
        'Currently on Module 3 of 5 in the Digital Literacy Programme.'),

    ('TR-068193', (SELECT module_id FROM training_module WHERE module_name = 'Service Rules & Conduct'),
        'DoPT Representative', 'Completed', '2026-03-08', 'TR-SR-2026-177',
        'Completed service rules training. Written assessment score 88%.'),

    ('TR-045702', (SELECT module_id FROM training_module WHERE module_name = 'Cyber Security Awareness'),
        'NIC Agartala Cell', 'Pending', NULL, NULL,
        'Registration confirmed. Training scheduled for the upcoming batch in June 2026.')

ON CONFLICT (certificate_number) DO NOTHING;

-- ============================================================
-- VERIFY — Run these to confirm setup
-- ============================================================
-- SELECT * FROM department;
-- SELECT * FROM employee;
-- SELECT * FROM training_module;
-- SELECT * FROM training_record;
