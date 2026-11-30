CREATE DATABASE GYM;
USE GYM;
CREATE TABLE CLIENT (
    client_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(15) NOT NULL
);
DESCRIBE CLIENT;
CREATE TABLE EQUIPMENT (
    equipment_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    brand VARCHAR(50) NOT NULL,
    category VARCHAR(20) NOT NULL,
    availability BOOLEAN NOT NULL DEFAULT TRUE,
    quantity INT NOT NULL,
    CONSTRAINT chk_quantity CHECK (quantity > 0),
    CONSTRAINT chk_category CHECK (category IN ('Free Weight', 'Cardio', 'Strength'))
);
DESCRIBE EQUIPMENT;
CREATE TABLE RENT (
    rent_id INT PRIMARY KEY,
    client_id INT NOT NULL,
    equipment_id INT NOT NULL,
    start_date DATETIME NOT NULL,
    end_date DATETIME,
    FOREIGN KEY (client_id) REFERENCES CLIENT(client_id),
    FOREIGN KEY (equipment_id) REFERENCES EQUIPMENT(equipment_id)
);
DESCRIBE RENT;
SHOW CREATE TABLE EQUIPMENT;
SHOW CREATE TABLE RENT;