# Gym Management System

A relational database project designed to manage the core operations of a gym — including members, trainers, managers, memberships, equipment, workouts, payments, and attendance. Built as part of a DBMS course assignment.

---

## Project Structure

```
Gym-management-system/
├── gym_management_schema.sql   # Full SQL schema — all CREATE TABLE statements
└── ER_to_table.docx            # ER diagram and ER-to-relational mapping document
```

---

## Database Schema Overview

The schema consists of **14 tables** covering all major entities and relationships in a gym system:

| Table | Description |
|-------|-------------|
| `Gym` | Stores gym details (name, address) |
| `Equipment` | Equipment inventory with brand information |
| `Gym_has_equipment` | M:N relationship between gyms and equipment |
| `Membership` | Membership plans with fees, goals, and duration |
| `Gym_offers_membership` | M:N relationship between gyms and memberships |
| `Payment` | Payment records linked to membership plans |
| `Workout` | Workout session identifiers |
| `Workout_exercises` | Multivalued attribute — exercises per workout |
| `Manager` | Manager profiles with salary and staff count |
| `Trainer` | Trainer profiles with specialization and rating |
| `Trainer_certifications` | Multivalued attribute — certifications per trainer |
| `Trainer_conducts_workout` | M:N relationship between trainers and workouts |
| `Gym_Member` | Member profiles linked to gym, membership, and workout |
| `Attendance` | Daily attendance log with in/out times |

---

## Entity-Relationship Design

Key design decisions reflected in the schema:

- **M:N relationships** handled via junction tables (`Gym_has_equipment`, `Gym_offers_membership`, `Trainer_conducts_workout`)
- **Multivalued attributes** normalized into separate tables (`Workout_exercises`, `Trainer_certifications`)
- **1:1 total participation** enforced between `Gym_Member` and `Payment` via `Member_pays_payment`
- **Referential integrity** maintained throughout using foreign key constraints

---

## How to Run

### Prerequisites

- MySQL / Oracle LiveSQL or any SQL-compatible RDBMS

### Steps

1. Clone the repository:
   ```bash
   git clone https://github.com/Mand4l0rian/Gym-management-system.git
   cd Gym-management-system
   ```

2. Open your SQL client (MySQL Workbench, Oracle LiveSQL, DBeaver, etc.)

3. Run the schema file to create all tables:
   ```sql
   SOURCE gym_management_schema.sql;
   ```
   Or paste the contents directly into your SQL editor and execute.

4. Tables will be created in the correct dependency order — no manual reordering needed.

---

## Tech Stack

- **Database:** MySQL / Oracle LiveSQL
- **Language:** SQL
- **Design:** Entity-Relationship (ER) modelling → relational schema mapping

---

## Course Details

**Course:** Database Management Systems (DBMS)  
**Institution:** Thapar Institute of Engineering & Technology, Patiala
