DDL: DATA DEFINITION LANGUAGE.
1) CREATE: DATABASE, TABLES
2) ALTER: 
3) DROP:
4) TRUNCATE:
/*Synatx for creating database
CREATE DATABASE database_name;*/
CREATE DATABASE ch_09_rom;

use database_name;
use ch_09_rom;

/*Syntax for creating table
CREATE TABLE table_name(column1 datatype, column2 datatype,
.....);*/

CREATE TABLE hospital_info(id int, hospital_name varchar(20),
loc varchar(30), no_of_doctors int, contact_no bigint);

DESC: Describe
DESC table_name;
DESC hospital_info;

DML:
SELECT: 

SELECT * FROM table_name;
FROM: 
CLAUSE

SELECT * FROM hospital_info;
ALTER:
1) ADD NEW COLUMN TO EXISTING TABLE.
2) REMOVE THE COLUMN FROM EXISTING TABLE.
3) RENAME COLUMN NAME;
4) CHANGE THE DATATYPE.
/*Synatx for adding new column
ALTER TABLE table_name ADD COLUMN column_name datatype;*/
ALTER TABLE hospital_info ADD COLUMN pincode int;

ALTER TABLE hospital_info ADD COLUMN no_of_patients int,
ADD COLUMN no_of_floor int;

2) REMOVE COLUMN FROM EXISTING TABLE.

/*Syntax for droping column from existing table
ALTER TABLE table_name DROP COLUMN column_name;*/
ALTER TABLE hospital_info DROP COLUMN no_of_floor;

3) Rename the column name
/*Syntax for renaming the column name
ALTER TABLE table_name RENAME COLUMN existing_column_name TO new_column_name;*/
ALTER TABLE hospital_info RENAME column no_of_doctors to no_of_nurse;
DESC hospital_info;
4) Change the datatype
/*Syntax for changing the datatype
ALTER TABLE table_name MODIFY column column_name datatype;*/
ALTER TABLE hospital_info MODIFY column no_of_nurse bigint;





CREATE TABLE patient_info(id int, patient_name varchar(30));

create database xworkz_sep;
DML: Data manipulation Language. 
1) Insert:

SELECT * FROM hospital_info;
where : 
select * from table_name where condition;

SELECT * FROM hospital_info where id = 1;

SELECT * FROM hospital_info where hospital_name = 'ESI';
SELECT * from hospital_info where id = 2 AND loc = 'BNG' AND hospital_name = 'Manipal';


AND:
COND1      COND2       RES
TRUE       TRUE        TRUE
TRUE       FALSE       FALSE
FALSE     TRUE         FALSE
FALSE     FALSE        FALSE










INSERT into table_name values( data, data,....);

INSERT INTO hospital_info values(1, 'Apollo', 'BNG', 10, 123456789, 560078, 100);
INSERT INTO hospital_info values(2, 'Manipal', 'BNG', 6, 6552552, 560055, 110);

INSERT INTO hospital_info(id, pincode) values(3, 562345);
INSERT INTO hospital_info(hospital_name, loc, no_of_nurse,contact_no, no_of_patients)
 values('KMC', 'BNG', 20, 76543210,120);











