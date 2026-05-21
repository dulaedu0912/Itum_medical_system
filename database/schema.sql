-- ITUM Medical Centre Database Schema
-- Users table only (for login/register feature)

CREATE DATABASE IF NOT EXISTS itum_medical_db;
USE itum_medical_db;

DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    university_id VARCHAR(20) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('student', 'staff', 'doctor', 'admin') DEFAULT 'student',
    department VARCHAR(100),
    phone VARCHAR(15),
    date_of_birth DATE,
    gender ENUM('male', 'female', 'other'),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Seed data: 6 demo users
-- All passwords are 'password123' (hashed with werkzeug scrypt)
INSERT INTO users (university_id, full_name, email, password_hash, role, department, phone, date_of_birth, gender) VALUES
('200001A', 'Kasun Perera', 'kasun@student.itum.lk', 'scrypt:32768:8:1$UNdfBKNcFBpoDvO3$2bbd17d1aeb4a5882821400807ea2d6bcb2aafe46b7463cd566d810b6d1e6f421388e1a79e5f0ba7248bac35a8b2056fe71ad120fd61c910568c5bf6f57699f7', 'student', 'Computer Science', '0771234567', '2001-03-15', 'male'),
('200002B', 'Nimali Fernando', 'nimali@student.itum.lk', 'scrypt:32768:8:1$UNdfBKNcFBpoDvO3$2bbd17d1aeb4a5882821400807ea2d6bcb2aafe46b7463cd566d810b6d1e6f421388e1a79e5f0ba7248bac35a8b2056fe71ad120fd61c910568c5bf6f57699f7', 'student', 'Engineering', '0779876543', '2000-07-22', 'female'),
('DOC001', 'Dr. Amara Silva', 'amara@doctor.itum.lk', 'scrypt:32768:8:1$UNdfBKNcFBpoDvO3$2bbd17d1aeb4a5882821400807ea2d6bcb2aafe46b7463cd566d810b6d1e6f421388e1a79e5f0ba7248bac35a8b2056fe71ad120fd61c910568c5bf6f57699f7', 'doctor', 'General Medicine', '0771111111', '1985-01-10', 'male'),
('DOC002', 'Dr. Kamala Jayawardena', 'kamala@doctor.itum.lk', 'scrypt:32768:8:1$UNdfBKNcFBpoDvO3$2bbd17d1aeb4a5882821400807ea2d6bcb2aafe46b7463cd566d810b6d1e6f421388e1a79e5f0ba7248bac35a8b2056fe71ad120fd61c910568c5bf6f57699f7', 'doctor', 'Psychology', '0772222222', '1988-05-20', 'female'),
('STAFF001', 'Ruwan Bandara', 'ruwan@staff.itum.lk', 'scrypt:32768:8:1$UNdfBKNcFBpoDvO3$2bbd17d1aeb4a5882821400807ea2d6bcb2aafe46b7463cd566d810b6d1e6f421388e1a79e5f0ba7248bac35a8b2056fe71ad120fd61c910568c5bf6f57699f7', 'staff', 'Administration', '0773333333', '1990-11-05', 'male'),
('ADMIN001', 'System Admin', 'admin@itum.lk', 'scrypt:32768:8:1$UNdfBKNcFBpoDvO3$2bbd17d1aeb4a5882821400807ea2d6bcb2aafe46b7463cd566d810b6d1e6f421388e1a79e5f0ba7248bac35a8b2056fe71ad120fd61c910568c5bf6f57699f7', 'admin', 'IT Department', '0774444444', '1980-06-15', 'male');
