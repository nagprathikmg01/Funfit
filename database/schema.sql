CREATE DATABASE IF NOT EXISTS funfit_db;
USE funfit_db;

CREATE TABLE IF NOT EXISTS batches (
    bid INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    time VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS participants (
    pid INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    bid INT,
    FOREIGN KEY (bid) REFERENCES batches(bid) ON DELETE SET NULL
);

-- Insert some dummy data for testing
INSERT INTO batches (name, time) VALUES ('Morning Yoga', '06:00 AM - 07:00 AM');
INSERT INTO batches (name, time) VALUES ('Cardio Blast', '05:00 PM - 06:00 PM');
INSERT INTO batches (name, time) VALUES ('Strength Training', '07:00 PM - 08:30 PM');
