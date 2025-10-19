USE patients_ms;

INSERT INTO patients
(id, first_name, last_name, date_of_birth, gender, phone_number, email, address, emergency_contact)
VALUES
('550e8400-e29b-41d4-a716-446655440000','John','Doe','1985-04-12','male','+1-555-123-4567','john.doe@example.com','123 Main St, New York, NY 10001','Jane Doe (Spouse)'),
('8b77b6a5-0f6d-4a7a-8e5b-1e8f1f4b1f7a','Alice','Nguyen',NULL,'female',NULL,'alice.nguyen@healthcare.org',NULL,NULL);
