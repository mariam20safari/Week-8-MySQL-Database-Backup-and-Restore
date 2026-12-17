-- =====================================================
-- WEEK 8 ASSIGNMENT: MYSQL DATABASE BACKUP AND RESTORE
-- =====================================================
-- IMPORTANT:
-- The mysqldump commands below are terminal commands.
-- They are written as SQL comments so this file can be
-- submitted as answer.sql. Run the commands in your
-- computer's terminal, not in the MySQL SQL editor.


-- -----------------------------------------------------
-- QUESTION 1: CREATING A COMPLETE DATABASE BACKUP
-- -----------------------------------------------------

-- Command:
-- mysqldump -u root -p sales > sales_backup.sql

-- Explanation:
-- mysqldump is a MySQL utility used to export a database.
-- -u root specifies the MySQL username.
-- -p makes MySQL prompt for the database password.
-- sales is the database being backed up.
-- The > symbol saves the backup into sales_backup.sql.
--
-- Why regular backups are important:
-- 1. They protect information from accidental deletion.
-- 2. They help recover data after hardware or system failure.
-- 3. They reduce the risk of permanently losing important data.
-- 4. They support disaster recovery and database migration.


-- -----------------------------------------------------
-- QUESTION 2: BACKING UP ALL DATABASES
-- -----------------------------------------------------

-- Command:
-- mysqldump -u root -p --all-databases > all_databases_backup.sql

-- Explanation:
-- -u root specifies the MySQL username.
-- -p prompts for the database password.
-- --all-databases exports all databases on the MySQL server.
-- The > symbol saves the backup into all_databases_backup.sql.
--
-- This is useful before a server migration because it creates
-- a backup of all databases, helping the administrator restore
-- the data on another server if needed.


-- -----------------------------------------------------
-- QUESTION 3: CREATING A DATA-ONLY DATABASE BACKUP
-- -----------------------------------------------------

-- Command:
-- mysqldump -u root -p --no-create-info sales > sales_data_only_backup.sql

-- Explanation:
-- --no-create-info excludes CREATE TABLE statements.
-- This exports the data (INSERT statements) without the
-- table structure. The backup can be used to load data into
-- tables that have already been created.
--
-- NOTE:
-- Question 3 was not included in the assignment text shared.
-- This answer uses the data-only backup objective listed in
-- the assignment overview. Check it against the full Question 3
-- instructions if they are provided separately.
