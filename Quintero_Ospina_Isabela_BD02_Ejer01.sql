-- BD02 - EXERCISE 1
-- Author: Isabela Quintero Ospina

CREATE DATABASE GYM;
USE GYM;

-- Creation of the CLIENT table 
CREATE TABLE CLIENT (
    client_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,

    CONSTRAINT uni_client_email UNIQUE(email)
);

-- Creation of the EQUIPMENT table
CREATE TABLE EQUIPMENT(
    equipment_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    brand VARCHAR(50) NOT NULL,
    category VARCHAR(20) NOT NULL,
    availability BOOLEAN NOT NULL DEFAULT TRUE,
    quantity INT NOT NULL,

    CONSTRAINT chk_equip_qty CHECK (quantity > 0),
    CONSTRAINT chk_equip_cat CHECK (category IN ('Free Weight', 'Cardio', 'Strength'))
);

-- Creation of the RENT table
CREATE TABLE RENT(
    rent_id INT PRIMARY KEY,
    client_id INT NOT NULL,
    equipment_id INT NOT NULL,
    start_date DATETIME NOT NULL,
    end_date DATETIME,

    CONSTRAINT fk_rent_client 
        FOREIGN KEY (client_id) 
        REFERENCES CLIENT(client_id),

    CONSTRAINT fk_rent_equip 
    FOREIGN KEY (equipment_id) 
    REFERENCES EQUIPMENT(equipment_id)
);