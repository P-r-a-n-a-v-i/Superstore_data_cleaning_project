<img width="1620" height="992" alt="Screenshot 2026-12-28 003716" src="https://github.com/user-attachments/assets/975b0d9a-f5ac-475e-b467-99d06eb31df6" />Data Cleaning with SQL

This project demonstrates a practical data cleaning workflow using SQL on a Superstor_Data containing 148 raw records. The goal was to transform messy, inconsistent data into a clean, reliable dataset ready for analysis.

What this project covers
Duplicate removal: Identifying and removing duplicate rows using ROW_NUMBER() with a CTE.
Data standardization: Trimming whitespace, normalizing text casing, and converting date fields to a consistent format.
Null handling: Filtering or filling missing values with COALESCE(), depending on each field's importance.
Column cleanup: Dropping unnecessary columns with ALTER TABLE ... DROP COLUMN.
Results


Tools
MySQL 

Repository structure
data/: raw and cleaned datasets
sql/: cleaning queries
Screenshot: [' [Uploading Screenshot 2026-12-28 003716.png…]']
