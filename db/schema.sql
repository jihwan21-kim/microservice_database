CREATE DATABASE IF NOT EXISTS patients_ms
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE patients_ms;

CREATE TABLE IF NOT EXISTS patients (
  id                CHAR(36)     NOT NULL PRIMARY KEY,    -- UUID string
  first_name        VARCHAR(100) NOT NULL,
  last_name         VARCHAR(100) NOT NULL,
  date_of_birth     DATE         NULL,
  gender            VARCHAR(32)  NULL,
  phone_number      VARCHAR(40)  NULL,
  email             VARCHAR(255) NULL,
  address           VARCHAR(255) NULL,
  emergency_contact VARCHAR(255) NULL,
  created_at        TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at        TIMESTAMP    NULL     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY idx_patients_name (last_name, first_name),
  KEY idx_patients_email (email)
);
