# STAT311 Hospital Management System

This repository contains the final project for the **STAT311: Modern Database Systems** course at Middle East Technical University.

## Project Overview
The project focuses on the design and implementation of a **Hospital Emergency Management System** using modern database concepts. The primary goal is to create a structured, efficient, and scalable database system to manage hospital emergency operations.

## System Design
- Designed a comprehensive **Entity–Relationship (ER) diagram** representing hospital workflows  
- Identified key entities such as patients, doctors, ambulances, drugs, rooms, operations, and intensive care units  
- Defined relationships to ensure **referential integrity** and minimize data redundancy  

## Database Implementation
- Implemented the database schema using **MySQL** via **phpMyAdmin**
- Created normalized tables with primary and foreign keys
- Populated tables using SQL `INSERT INTO` commands
- Ensured data consistency and integrity across all relations

## Querying and Analysis
- Wrote SQL queries to retrieve and analyze hospital data, including:
  - Doctors by department
  - Patients ordered by age and grouped by gender
  - Drug usage and stock information
  - Room capacities and availability
  - Intensive care unit staffing statistics
- Executed queries programmatically using **Python (PyMySQL)**

## Tools and Technologies
- MySQL  
- phpMyAdmin  
- Python (PyMySQL)  
- VMware Workstation  

## Files
- `STAT311_Hospital_Management_System_Report.pdf` — Project report (ER diagram, schema design, sample queries)
- `hospitalemergency.sql` — SQL script to create and populate the database
- `hospital_queries.py` — Python script (PyMySQL) to run example queries
 
## How to Set Up (MySQL)
1. Create the database:
   ```sql
   CREATE DATABASE hospitalemergency;
   mysql -u root -p hospitalemergency < hospitalemergency.sql
   python hospital_queries.py

## Notes
This repository is intended for academic and portfolio purposes and demonstrates practical application of database design, SQL querying, and database–Python integration.
