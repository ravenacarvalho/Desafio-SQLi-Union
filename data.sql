DROP DATABASE IF EXISTS testdb;
CREATE DATABASE testdb;
USE testdb;

-- Tabela de cursos 
CREATE TABLE courses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  description TEXT
);

INSERT INTO courses (name, description) VALUES
('Introduction to Security', 'Basics of web security.'),
('Web Dev 101', 'Learn to build sites.'),
('Database Fundamentals', 'Intro to SQL and DB design.'),
('Programming Logic', 'Build the fundamental level of programming logic'),
('Python Course', 'Become an python expert in 1 week');

-- Tabela de users que guarda a flag no campo notes 
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100),
  password VARCHAR(255),
  notes TEXT
);

-- Admin user com flag dentro de notes
INSERT INTO users (username, password, notes) VALUES
('admin', 'not_for_auth', 'FLAG{a1B2c3D4e5F6g7H8}'),
('guest', 'not_for_auth', 'SD{FLAG_GUEST_00000}');
