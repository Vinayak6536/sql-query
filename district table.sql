create database list;

CREATE TABLE Districts (
    DistrictID INT,
    DistrictName VARCHAR(30),
    State VARCHAR(30),
    Country VARCHAR(20),
    Population INT,
    AreaSqKm bigint,
    EstablishedYear INT,
    pinCode VARCHAR(20),
    IsUrban BOOLEAN,
    AdminCenter VARCHAR(25)
);

desc districts;

-- Insert values

insert into DISTRICTS VALUES(1, 'Bagalkot', 'Karnataka', 'India', 1889752, 6575, 1997, '587101', FALSE, 'Bagalkot');
insert into DISTRICTS VALUES(2, 'Ballari', 'Karnataka', 'India', 2461327, 8450, NULL, '583101', TRUE, 'Ballari');
insert into DISTRICTS VALUES(3, 'Belagavi', 'Karnataka', 'India', 4778439, 13415, 1956, '590001', TRUE, 'Belagavi');
insert into DISTRICTS VALUES(4, 'Bengaluru Urban', 'Karnataka', 'India', 9621551, 2190, 1956, '560001', TRUE, 'Bengaluru');
insert into DISTRICTS VALUES(5, 'Bengaluru Rural', 'Karnataka', 'India', 990923, 2259, 1986, '561201', FALSE, 'Bengaluru Rural');
insert into DISTRICTS VALUES(6, 'Bidar', 'Karnataka', 'India', 1703300, 5448, NULL, '585401', TRUE, 'Bidar');
insert into DISTRICTS VALUES(7, 'Chamarajanagar', 'Karnataka', 'India', 1020791, 5101, NULL, '571313', FALSE, 'Chamarajanagar');
insert into DISTRICTS VALUES(8, 'Chikkaballapura', 'Karnataka', 'India', 1255104, 4244, 2007, '561201', FALSE, 'Chikkaballapura');
insert into DISTRICTS VALUES(9, 'Chikkamagaluru', 'Karnataka', 'India', 1139367, 7201, NULL, '577101', FALSE, 'Chikkamagaluru');
insert into DISTRICTS VALUES(10, 'Chitradurga', 'Karnataka', 'India', 1659456, 8440, NULL, '577501', FALSE, 'Chitradurga');
insert into DISTRICTS VALUES(11, 'Dakshina Kannada', 'Karnataka', 'India', 2083625, 4866, NULL, '575001', TRUE, 'Mangaluru');
insert into DISTRICTS VALUES(12, 'Davanagere', 'Karnataka', 'India', 1946490, 5924, 1997, '577004', TRUE, 'Davanagere');
insert into DISTRICTS VALUES(13, 'Dharwad', 'Karnataka', 'India', 1846993, 4260, NULL, '580001', TRUE, 'Dharwad');
insert into DISTRICTS VALUES(14, 'Gadag', 'Karnataka', 'India', 1064570, 4656, NULL, '582101', FALSE, 'Gadag');
insert into DISTRICTS VALUES(15, 'Hassan', 'Karnataka', 'India', 1776221, 6814, NULL, '573201', FALSE, 'Hassan');
insert into DISTRICTS VALUES(16, 'Haveri', 'Karnataka', 'India', 1597668, 4823, NULL, '581110', FALSE, 'Haveri');
insert into DISTRICTS VALUES(17, 'Kalaburagi', 'Karnataka', 'India', 5077963, 10951, NULL, '585101', TRUE, 'Kalaburagi');
insert into DISTRICTS VALUES(18, 'Kodagu', 'Karnataka', 'India', 554519, 4102, NULL, '571201', FALSE, 'Madikeri');
insert into DISTRICTS VALUES(19, 'Kolar', 'Karnataka', 'India', 1536401, 8229, NULL, '563101', FALSE, 'Kolar');
insert into DISTRICTS VALUES(20, 'Koppal', 'Karnataka', 'India', 1389920, 5854, NULL, '583231', FALSE, 'Koppal');

select * FROM DISTRICTS;
-- where clause
select * from DISTRICTS where districtname='kolar';
select * from DISTRICTS where country='india';
select * from DISTRICTS where areasqkm=8450;
select * from DISTRICTS where AdminCenter='Chikkamagaluru';
select * from DISTRICTS where DistrictID=3;



-- and operator
select * from DISTRICTS where DistrictID=3 and Population='1776221';

SELECT * FROM Districts WHERE DistrictID = 1 AND DistrictName = 'Bagalkot';

SELECT * FROM Districts WHERE DistrictID = 2 AND DistrictName = 'Ballari';

SELECT * FROM Districts WHERE DistrictID = 5 AND DistrictName = 'Bengaluru Rural';

SELECT * FROM Districts WHERE DistrictID = 6 AND DistrictName = 'Bidar';

SELECT * FROM Districts WHERE DistrictID = 16 AND DistrictName = 'Haveri';



-- or operator
SELECT * FROM Districts WHERE DistrictID = 18 or DistrictName = 'Haveri';

SELECT * FROM Districts WHERE DistrictID = 14 or DistrictName = 'belagavi';

SELECT * FROM Districts WHERE DistrictID = 18 or DistrictName = 'Haveri' or DistrictName = 'belagavi' or DistrictID = 1;

SELECT * FROM Districts WHERE admincenter='haveri' or pincode = 587102 or country='india';

SELECT * FROM Districts WHERE DistrictID = 13 or Population = 1389920 or DistrictID = 11;



-- in operator
SELECT * FROM Districts WHERE DistrictID in(1,3,5,7,9,12,34);

SELECT * FROM Districts WHERE pinCode in(577004,582101,571313,561201,577101,577501,575001);

SELECT * FROM Districts WHERE DistrictID in(12,23,15,17,19,14,14,56);

SELECT * FROM Districts WHERE DistrictName in('Gadag','Chitradurga');

SELECT * FROM Districts WHERE isurban in(1);


-- not in operator
SELECT * FROM Districts WHERE DistrictID not in(1,3,5,7,9,12,34);

SELECT * FROM Districts WHERE pinCode not in(577004,582101,571313,561201,577101,577501,575001);

SELECT * FROM Districts WHERE DistrictID not in(12,23,15,17,19,14,14,56);

SELECT * FROM Districts WHERE DistrictName not in('Gadag','Chitradurga');

SELECT * FROM Districts WHERE isurban not in(1);



-- between operator
SELECT * FROM Districts WHERE Districtid between 3 and 14;

SELECT * FROM Districts WHERE Districtname between 'a' and 'g';

SELECT * FROM Districts WHERE pincode between 587101 and 577101;

SELECT * FROM Districts WHERE areasqkm between 5000 and 7000;

SELECT * FROM Districts WHERE establishedyear between 1995 and 2000;


-- not in operator
SELECT * FROM Districts WHERE DistrictID not in(1,3,5,7,9,12,34);

SELECT * FROM Districts WHERE pinCode not in(577004,582101,571313,561201,577101,577501,575001);

SELECT * FROM Districts WHERE DistrictID not in(12,23,15,17,19,14,14,56);

SELECT * FROM Districts WHERE DistrictName not in('Gadag','Chitradurga');

SELECT * FROM Districts WHERE isurban not in(1);



-- Not between operator
SELECT * FROM Districts WHERE Districtid not between 3 and 14;

SELECT * FROM Districts WHERE Districtname not between 'a' and 'g';

SELECT * FROM Districts WHERE pincode not between 587101 and 577101;

SELECT * FROM Districts WHERE areasqkm not between 5000 and 7000;

SELECT * FROM Districts WHERE establishedyear not between 1995 and 2000;



select * from districts order by districtid desc;  -- Descending order

select * from districts order by districtid asc;  -- ascending order























