# Employee Management System

A desktop program for keeping employee records, written in C# (Windows Forms) with a Microsoft SQL Server database. I built it as a course project at Karabük University.

## What it does

- A login screen where every account has a role.
- An admin opens the main menu and can add, edit and delete employees.
- Other users can only view the list of employees.
- Each employee has an ID, name, age, email, salary, date of birth and benefits.
- Before saving, the program checks that no field is empty and that the date of birth is written as yyyy-MM-dd.

## Built with

- C# and Windows Forms on .NET Framework 4.7.2
- Microsoft SQL Server
- Visual Studio

## How to run it

1. Install SQL Server (the free Express edition is enough) and SQL Server Management Studio.
2. Open `database.sql` in SQL Server Management Studio and run it. It creates the `employeedb` database, the two tables and two test accounts.
3. Open `EmployeeManagment.sln` in Visual Studio.
4. The program connects to `Data Source=localhost`. If your server has a different name (with SQL Server Express it is usually `localhost\SQLEXPRESS`), change it in `Form2.cs`, `Form3.cs` and `EmployeeInfo.cs`.
5. Press F5 to build and start the program.

Test accounts:

| Username | Password  | What it can do           |
|----------|-----------|--------------------------|
| admin    | admin123  | Add, edit and delete     |
| viewer   | viewer123 | View the employee list   |

## Files

- `Form3.cs`: login screen
- `Form1.cs`: main menu for admins
- `Form2.cs`: add, edit and delete employees
- `EmployeeInfo.cs`: view-only list of employees
- `database.sql`: creates the database and tables

## What I would improve next

- Save passwords as hashes instead of plain text
- Keep the connection string in one place (`App.config`) instead of three files
- Add a search box to find employees by name
