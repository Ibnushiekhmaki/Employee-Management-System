-- Creates the database, the two tables and two test accounts
-- for the Employee Management System.
-- Run it once in SQL Server Management Studio.

CREATE DATABASE employeedb;
GO

USE employeedb;
GO

-- Employees that the program shows, adds, edits and deletes.
-- The id is chosen by the user and must be unique.
CREATE TABLE emptab (
    id           INT           PRIMARY KEY,
    employeename NVARCHAR(100) NOT NULL,
    age          INT           NOT NULL,
    email        NVARCHAR(100) NOT NULL,
    salary       INT           NOT NULL,
    dob          DATE          NOT NULL,
    benefit      NVARCHAR(200) NOT NULL
);
GO

-- Accounts for the login screen.
-- Role 'admin' can add, edit and delete. Any other role can only view.
CREATE TABLE usertab (
    username NVARCHAR(50) PRIMARY KEY,
    password NVARCHAR(50) NOT NULL,
    role     NVARCHAR(20) NOT NULL
);
GO

-- Two accounts for testing. Change these passwords before any real use.
INSERT INTO usertab (username, password, role) VALUES ('admin', 'admin123', 'admin');
INSERT INTO usertab (username, password, role) VALUES ('viewer', 'viewer123', 'user');
GO
