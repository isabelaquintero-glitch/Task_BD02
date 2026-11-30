-- BD02 - EXERCISE 2
-- Author: Isabela Quintero Ospina

USE GYM;

-- Add the tier field to the EQUIPMENT TABLE
ALTER TABLE EQUIPMENT
ADD COLUMN tier VARCHAR(10) NOT NULL,
ADD CONSTRAINT chk_equip_tier CHECK (tier IN ('Free', 'Normal', 'Premium'));

-- Establish a minimun quantity for EQUIPMENT
ALTER TABLE EQUIPMENT
ADD CONSTRAINT chk_equip_min_qty CHECK (quantity >=3);

-- Establish a restriction for the registration date 
ALTER TABLE CLIENT 
ADD CONSTRAINT chk_client_reg_date CHECK(registration_date > '2026-03-13');

-- A restriction for the rental's start time
ALTER TABLE RENT
ADD CONSTRAINT chk_rent_start_time CHECK(TIME(start_date) BETWEEN '06:00:00' AND '21:00:00');

-- Remove the previous constraint quantity field
ALTER TABLE EQUIPMENT 
DROP CHECK chk_equip_qty;

-- Delete the phone number column of the CLIENT table
ALTER TABLE CLIENT
DROP COLUMN phone_number;

-- Unique name for each equipment
ALTER TABLE EQUIPMENT 
ADD CONSTRAINT uniq_equip_name UNIQUE(name);

-- Change the rent table primary key to the combination of identifier fields
ALTER TABLE RENT 
DROP PRIMARY KEY,
ADD PRIMARY KEY(rent_id, client_id, equipment_id);

-- Create a unique index to validate that one equipment is being used at a time
CREATE UNIQUE INDEX uniq_rent_client
ON RENT ((CASE WHEN end_date IS NULL THEN client_id ELSE NULL END));

-- Rename CLIENT table to MEMBER
ALTER TABLE CLIENT
RENAME TO MEMBER;

-- Remove the RENT table
DROP TABLE RENT;

-- Create a user with password
CREATE USER 'isabela'@'localhost'
IDENTIFIED BY 'Gym_Exercises26!';

-- Grant SELECT and INSERT privileges 
GRANT SELECT, INSERT ON GYM.EQUIPMENT TO 'isabela'@'localhost';

SHOW GRANTS FOR 'isabela'@'localhost';