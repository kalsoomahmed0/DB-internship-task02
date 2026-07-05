-- Migration script: Internship Management System
-- Creates the schema and loads mock intern application data

CREATE DATABASE IF NOT EXISTS internship_management;
USE internship_management;

CREATE TABLE IF NOT EXISTS interns (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    status VARCHAR(20),
    applied_date DATE
);

INSERT INTO interns (name, email, status, applied_date) VALUES
('Ali Raza', 'ali.raza@example.com', 'Accepted', '2026-01-10'),
('Sara Khan', 'sara.khan@example.com', 'Pending', '2026-02-15'),
('Bilal Ahmed', 'bilal.ahmed@example.com', 'Rejected', '2026-01-25'),
('Ayesha Malik', 'ayesha.malik@example.com', 'Accepted', '2026-03-01'),
('Usman Tariq', 'usman.tariq@example.com', 'Pending', '2026-03-10');
