Lab 5: Complex Queries in SQL & Library Reviews Web Application

Overview

This repository contains the complete implementation for Lab 5: Complex Queries in SQL. The project demonstrates advanced SQL querying techniques—including scalar and correlated subqueries, EXISTS / NOT EXISTS, ANY / ALL, relational division, derived tables, set operations (UNION, UNION ALL, INTERSECT, EXCEPT), conditional expressions (CASE, COALESCE), and database views—applied across two relational schemas:

Part I – Company Database (Problem 1): Complex analytical queries (Q1.1–Q1.11), view management (dept_summary), and verified query outputs.

Part II – Library Database (Problem 2 & Web Application): Schema extension with a REVIEW table (enforcing CHECK and UNIQUE constraints and ON DELETE CASCADE referential integrity), a book_details view, seed data, standalone SQL scripts (F2.1–F2.6), and an interactive Flask web interface.

System Requirements

Database Server: MySQL 8.0.31 or later

(Required for native support of INTERSECT and EXCEPT set operators).

Python Environment: Python 3.10 or later

Python Packages: Flask, pymysql (listed in website/requirements.txt)

Database Client: MySQL Workbench or MySQL Command-Line Client (mysql)

Repository Structure

All deliverables are organized in the root project directory as required:

lab5-2304242/
├── problem1_DDL.sql        # Schema definition (DDL) for the Company tables
├── problem1_DML.sql        # Seed data (DML) for the Company tables covering all Lab 5 cases
├── problem1_Answers.txt    # Complete SQL queries, actual outputs, and explanations for Q1.1–Q1.11
├── problem2_DDL.sql        # Schema definition (DDL) for the 7 Library tables + book_details view
├── problem2_DML.sql        # Seed data (DML) for the 7 Library tables (including REVIEW records)
├── problem2_Queries.sql    # Standalone runnable SQL queries for F2.1–F2.6 with labels
├── README.md               # Comprehensive setup, execution, and verification guide
└── website/                # Flask web application for Problem 2 (F2.1–F2.6)
    ├── app.py              # Flask routes, database connection, and error handling
    ├── lab5_queries.py     # Parameter-safe SQL queries powering the Lab 5 web routes
    ├── requirements.txt    # Python package dependencies
    ├── settings.env        # Local database credentials and Flask session configuration
    ├── static/             # CSS stylesheets, client-side validation scripts, and assets
    └── templates/          # Jinja2 HTML templates for the Library reports and UI


Database Architecture & Design

1. Problem 1: Company Schema (problem1_DDL.sql & problem1_DML.sql)

Tables: DEPARTMENT, EMPLOYEE, PROJECT, WORKS_ON, DEPENDENT

Key Features in Seed Data:

Employees earning above their own department's average salary.

Employees without dependents and employees who do not supervise anyone.

A department (Marketing, Dnumber = 4) that employs staff but controls no projects (used to verify EXCEPT and NOT EXISTS).

A project (Research Study, Pnumber = 104) with zero employee assignments (used to verify LEFT JOIN + COALESCE).

Employees working on all projects controlled by a multi-project department (Dnumber = 1), enabling relational division (Q1.6).

A dependent sharing a first name with an employee's last name (Ali), demonstrating duplicate handling between UNION and UNION ALL.

2. Problem 2: Library Schema (problem2_DDL.sql & problem2_DML.sql)

Tables (7 Total):

AUTHOR (author_id, name, country)

PUBLISHER (publisher_id, name, country)

CATEGORY (category_id, name)

BOOK (book_id, title, price, publish_year, author_id, publisher_id, category_id)

MEMBER (member_id, name, email, join_date)

LOAN (loan_id, book_id, member_id, loan_date, return_date)

REVIEW (review_id, book_id, member_id, rating, review_date)

Constraints & Integrity Rules:

Foreign keys across BOOK, LOAN, and REVIEW enforce ON DELETE CASCADE so deleting a book automatically removes its loans and reviews.

CHECK (rating BETWEEN 1 AND 5) ensures valid review scores.

UNIQUE (book_id, member_id) prevents a member from reviewing the same book more than once.

Database View (book_details):

Joins BOOK, AUTHOR, PUBLISHER, and CATEGORY into a reusable virtual table used directly by queries F2.1 and F2.3.

Step-by-Step Setup & Execution

Step 1: Verify MySQL Version

Open a terminal or command prompt and verify that MySQL is version 8.0.31 or higher:

mysql -u root -p -e "SELECT VERSION();"


Step 2: Import the SQL Scripts

Run the DDL and DML scripts in order using the MySQL CLI (or open and execute them sequentially in MySQL Workbench):

mysql -u root -p < problem1_DDL.sql
mysql -u root -p < problem1_DML.sql
mysql -u root -p < problem2_DDL.sql
mysql -u root -p < problem2_DML.sql


(Note: All scripts are idempotent and can be re-run safely without duplicating seed rows.)

Step 3: Run Standalone SQL Queries (Optional CLI Verification)

To inspect the raw SQL results for Problem 2 directly in the MySQL client:

mysql -u root -p lab4_2304242 < problem2_Queries.sql


Step 4: Configure & Start the Flask Web Application

Navigate to the website/ directory:

cd website


Install the required Python dependencies (if not already installed):

pip install -r requirements.txt


Ensure website/settings.env contains your local MySQL connection settings (DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_NAME=lab4_2304242).

Start the Flask server:

python app.py


Open the local URL printed in the terminal (by default http://127.0.0.1:5004/library), log in to your account, and navigate through the Lab 5 report tabs.

Press Ctrl + C in the terminal to stop the server when finished.

Web Application Features & Query Mapping (F2.1–F2.6)

Query ID

Page Title

Web Route

SQL Techniques & Concepts Used

F2.1

Above the Average

/library/lab5/above-average

Scalar subquery (AVG(price)), book_details view, multi-column ORDER BY

F2.2

Never Borrowed

/library/lab5/never-borrowed

Correlated NOT EXISTS subqueries for unborrowed books and inactive members

F2.3

Best of the Category

/library/lab5/best-of-category

Correlated subqueries (MAX and AVG per category) using the book_details view

F2.4

Active Members

/library/lab5/active-members

Derived table (FROM (SELECT ...) t), HAVING comparison, and EXISTS subquery

F2.5

Reviews

/library/lab5/reviews

LEFT JOIN, COALESCE, CASE rating classification (Excellent, Good, Fair, No review), and HAVING

F2.6

Countries & People

/library/lab5/countries-people

Set operations: UNION, INTERSECT, EXCEPT, and UNION ALL with literal type tags

Expected Verification Highlights

F2.1: Displays books priced above the library average (17.36), led by Fantastic Beasts (30.00), ordered from most expensive to cheapest.

F2.2: Lists unborrowed books (Fantastic Beasts, Homage to Catalonia, lolo) and member Hana Mostafa (0 loans).

F2.3: Identifies the highest-priced book in each category (Fantasy: 30.00, History: 17.50, Literature: 20.00) alongside all books exceeding their category's average price.

F2.4: Computes the overall average loans per member (2.40), highlights members exceeding that threshold (Amina Ali with 5, Nour Ahmed with 3), and lists authors with borrowed titles.

F2.5: Summarizes review counts, average ratings, and quality labels across all 11 books, and filters books rated above the overall review average.

F2.6: Demonstrates set union (Egypt, Spain, United Kingdom), intersection (Egypt, United Kingdom), difference (Spain), and combined person directory (Author / Member).