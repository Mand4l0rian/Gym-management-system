-- =============================================================
-- Gym Management System - Database Schema
-- =============================================================

-- Creating the Gym table
CREATE TABLE Gym (
    gym_id INT PRIMARY KEY,
    gym_name VARCHAR(100) NOT NULL,
    gym_address VARCHAR(255) NOT NULL
);

-- Creating the Equipment table
CREATE TABLE Equipment (
    equipment_id INT PRIMARY KEY,
    equipment_name VARCHAR(100) NOT NULL,
    brand VARCHAR(100) NOT NULL
);

-- Creating the Gym_has_equipment table (M:N relationship)
CREATE TABLE Gym_has_equipment (
    equipment_id INT,
    gym_id INT,
    PRIMARY KEY (equipment_id, gym_id),
    FOREIGN KEY (equipment_id) REFERENCES Equipment(equipment_id),
    FOREIGN KEY (gym_id) REFERENCES Gym(gym_id)
);

-- Creating the Membership table
CREATE TABLE Membership (
    membership_name VARCHAR(50) PRIMARY KEY,
    membership_fees DECIMAL(10, 2) NOT NULL,
    goal VARCHAR(255),
    membership_duration INT NOT NULL -- duration in days/months
);

-- Creating the Gym_offers_membership table (M:N relationship)
CREATE TABLE Gym_offers_membership (
    membership_name VARCHAR(50),
    gym_id INT,
    PRIMARY KEY (membership_name, gym_id),
    FOREIGN KEY (membership_name) REFERENCES Membership(membership_name),
    FOREIGN KEY (gym_id) REFERENCES Gym(gym_id)
);

-- Creating the Payment table
CREATE TABLE Payment (
    payment_id INT PRIMARY KEY,
    amount DECIMAL(10, 2) NOT NULL,
    payment_date DATE NOT NULL,
    membership_name VARCHAR(50) NOT NULL,
    FOREIGN KEY (membership_name) REFERENCES Membership(membership_name)
);

-- Creating the Workout table
CREATE TABLE Workout (
    workout_id INT PRIMARY KEY
);

-- Creating the Workout_exercises table (multivalued attribute)
CREATE TABLE Workout_exercises (
    workout_id INT,
    exercises VARCHAR(100),
    PRIMARY KEY (workout_id, exercises),
    FOREIGN KEY (workout_id) REFERENCES Workout(workout_id)
);

-- Creating the Manager table
CREATE TABLE Manager (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    employee_address VARCHAR(255) NOT NULL,
    phone_no VARCHAR(20) NOT NULL,
    gender CHAR(1),
    age INT,
    email VARCHAR(100),
    salary DECIMAL(10, 2) NOT NULL,
    experience_years INT NOT NULL,
    staff_count INT NOT NULL,
    gym_id INT NOT NULL,
    FOREIGN KEY (gym_id) REFERENCES Gym(gym_id)
);

-- Creating the Trainer table
CREATE TABLE Trainer (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    employee_address VARCHAR(255) NOT NULL,
    phone_no VARCHAR(20) NOT NULL,
    gender CHAR(1),
    age INT,
    email VARCHAR(100),
    salary DECIMAL(10, 2) NOT NULL,
    specialization VARCHAR(100),
    experience_years INT NOT NULL,
    rating DECIMAL(3, 2),
    gym_id INT NOT NULL,
    FOREIGN KEY (gym_id) REFERENCES Gym(gym_id)
);

-- Creating the Trainer_certifications table (multivalued attribute)
CREATE TABLE Trainer_certifications (
    employee_id INT,
    certifications VARCHAR(100),
    PRIMARY KEY (employee_id, certifications),
    FOREIGN KEY (employee_id) REFERENCES Trainer(employee_id)
);

-- Creating the Trainer_conducts_workout table (M:N relationship)
CREATE TABLE Trainer_conducts_workout (
    workout_id INT,
    employee_id INT,
    PRIMARY KEY (workout_id, employee_id),
    FOREIGN KEY (workout_id) REFERENCES Workout(workout_id),
    FOREIGN KEY (employee_id) REFERENCES Trainer(employee_id)
);

-- Creating the Gym_Member table
CREATE TABLE Gym_Member (
    m_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    member_address VARCHAR(255) NOT NULL,
    phone_no NUMBER(10) NOT NULL,
    gender CHAR(1),
    age INT,
    email VARCHAR(100),
    height DECIMAL(5, 2), -- height in cm
    weight DECIMAL(5, 2), -- weight in kg
    workout_id INT NOT NULL,
    gym_id INT NOT NULL,
    membership_name VARCHAR(50) NOT NULL,
    FOREIGN KEY (workout_id) REFERENCES Workout(workout_id),
    FOREIGN KEY (gym_id) REFERENCES Gym(gym_id),
    FOREIGN KEY (membership_name) REFERENCES Membership(membership_name)
);

-- Creating the Member_pays_payment table (1:1 relationship with total participation)
CREATE TABLE Member_pays_payment (
    payment_id INT,
    payment_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    m_id INT,
    member_name VARCHAR(100) NOT NULL,
    member_address VARCHAR(255) NOT NULL,
    phone_no NUMBER(10) NOT NULL,
    gender CHAR(1),
    age INT,
    email VARCHAR(100),
    height DECIMAL(5, 2),
    weight DECIMAL(5, 2),
    PRIMARY KEY (payment_id, m_id),
    FOREIGN KEY (payment_id) REFERENCES Payment(payment_id),
    FOREIGN KEY (m_id) REFERENCES Gym_Member(m_id)
);

-- Creating the Attendance table
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    attendence_date DATE NOT NULL,
    in_time TIME NOT NULL,
    out_time TIME,
    m_id INT NOT NULL,
    employee_id INT NOT NULL,
    FOREIGN KEY (m_id) REFERENCES Gym_Member(m_id),
    FOREIGN KEY (employee_id) REFERENCES Trainer(employee_id)
    -- Note: employee_id references Trainer; extend to Manager if needed
);
