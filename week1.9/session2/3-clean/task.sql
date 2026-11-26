.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- YOU SHOULD RUN ANY 'UPDATES' AS SELECTS FIRST - it's very easy to accidentally update more than you intended..

UPDATE restaurants SET cuisine = CONCAT(UPPER(SUBSTRING(cuisine, 1, 1)), LOWER(SUBSTRING(cuisine, 2, LENGTH(cuisine))));
UPDATE restaurants SET postcode = UPPER(TRIM(postcode));
