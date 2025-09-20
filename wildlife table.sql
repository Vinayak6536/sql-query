CREATE DATABASE WildlifeDB;
USE WildlifeDB;

CREATE TABLE Wildlife (
    WildlifeID INT,
    Name VARCHAR(20),
    Species VARCHAR(30),
    Habitat VARCHAR(20),
    Country VARCHAR(10),
    Population INT,
    Protected BOOLEAN,
    SanctuaryName VARCHAR(20),
    YearDiscovered INT,
    ThreatLevel VARCHAR(20)
);

-- inserts
INSERT INTO Wildlife VALUES (1, 'Asian Elephant', 'Elephant', 'Forest', 'India', 6000, TRUE, 'Nagarhole', 1800, 'Vulnerable');
INSERT INTO Wildlife VALUES (2, 'Bengal Tiger', 'Tiger', 'Forest', 'India', 450, TRUE, 'Bandipur', 1900, 'Endangered');
INSERT INTO Wildlife VALUES (3, 'Indian Leopard', 'Leopard', 'Forest', 'India', 1500, TRUE, 'BRT', 1850, 'Vulnerable');
INSERT INTO Wildlife VALUES (4, 'Sloth Bear', 'Bear', 'Forest', 'India', 800, TRUE, 'Daroji', 1873, 'Vulnerable');
INSERT INTO Wildlife VALUES (5, 'Gaur', 'Bison', 'Forest', 'India', 2500, TRUE, 'Kudremukh', 1827, 'Vulnerable');
INSERT INTO Wildlife VALUES (6, 'Dhole', 'Wild Dog', 'Forest', 'India', 500, TRUE, 'Bandipur', 1905, 'Endangered');
INSERT INTO Wildlife VALUES (7, 'King Cobra', 'Snake', 'Rainforest', 'India', 200, TRUE, 'Agumbe', 1836, 'Vulnerable');
INSERT INTO Wildlife VALUES (8, 'Pangolin', 'Pangolin', 'Forest', 'India', 300, TRUE, 'Bannerghatta', 1800, 'Endangered');
INSERT INTO Wildlife VALUES (9, 'Giant Squirrel', 'Squirrel', 'Forest', 'India', 1000, TRUE, 'Kudremukh', 1801, 'Least Concern');
INSERT INTO Wildlife VALUES (10, 'Lion-tailed Macaque', 'Macaque', 'Rainforest', 'India', 400, TRUE, 'Sharavathi', 1812, 'Endangered');
INSERT INTO Wildlife VALUES (11, 'Otter', 'Otter', 'Wetlands', 'India', 900, TRUE, 'Ranganathittu', 1855, 'Vulnerable');
INSERT INTO Wildlife VALUES (12, 'Junglefowl', 'Bird', 'Forest', 'India', 1200, FALSE, NULL, 1783, 'Least Concern');
INSERT INTO Wildlife VALUES (13, 'Bonnet Macaque', 'Macaque', 'Urban', 'India', 15000, FALSE, NULL, 1821, 'Least Concern');
INSERT INTO Wildlife VALUES (14, 'Cobra', 'Snake', 'Plains', 'India', 10000, FALSE, NULL, 1758, 'Least Concern');
INSERT INTO Wildlife VALUES (15, 'Peacock', 'Bird', 'Forest', 'India', 25000, FALSE, NULL, 1758, 'Least Concern');
INSERT INTO Wildlife VALUES (16, 'Wild Boar', 'Boar', 'Forest', 'India', 5000, FALSE, NULL, 1800, 'Least Concern');
INSERT INTO Wildlife VALUES (17, 'Mongoose', 'Mongoose', 'Scrub', 'India', 6000, FALSE, NULL, 1822, 'Least Concern');
INSERT INTO Wildlife VALUES (18, 'Blackbuck', 'Antelope', 'Grassland', 'India', 1200, TRUE, 'Jayamangali', 1857, 'Near Threatened');
INSERT INTO Wildlife VALUES (19, 'Painted Stork', 'Bird', 'Wetlands', 'India', 3500, TRUE, 'Ranganathittu', 1824, 'Near Threatened');
INSERT INTO Wildlife VALUES (20, 'Star Tortoise', 'Tortoise', 'Grassland', 'India', 800, TRUE, 'Bannerghatta', 1831, 'Vulnerable');


desc wildlife;

select * from wildlife;

-- where clause
SELECT * FROM Wildlife WHERE Name = 'Bengal Tiger';
SELECT * FROM Wildlife WHERE Country = 'India';
SELECT * FROM Wildlife WHERE SanctuaryName = 'Bandipur';
SELECT * FROM Wildlife WHERE ThreatLevel = 'Endangered';
SELECT * FROM Wildlife WHERE Habitat = 'Forest';

-- and operator
SELECT * FROM Wildlife WHERE Name = 'King Cobra' AND Protected = TRUE;

SELECT * FROM Wildlife WHERE Habitat = 'Forest' AND ThreatLevel = 'Vulnerable';

SELECT * FROM Wildlife WHERE Population > 1000 AND Protected = TRUE;

SELECT * FROM Wildlife WHERE SanctuaryName = 'Kudremukh' AND ThreatLevel = 'Vulnerable';

SELECT * FROM Wildlife WHERE YearDiscovered > 1800 AND Habitat = 'Wetlands';


-- or operator
SELECT * FROM Wildlife WHERE Name = 'Peacock' OR Name = 'Otter';

SELECT * FROM Wildlife WHERE ThreatLevel = 'Endangered' OR ThreatLevel = 'Vulnerable';

SELECT * FROM Wildlife WHERE Habitat = 'Urban' OR Habitat = 'Scrub';

SELECT * FROM Wildlife WHERE Protected = TRUE OR SanctuaryName = 'Ranganathittu';

SELECT * FROM Wildlife WHERE Country = 'India' OR Population < 1000;


-- in operator
SELECT * FROM Wildlife WHERE Name IN ('Gaur', 'Sloth Bear', 'Otter');

SELECT * FROM Wildlife WHERE ThreatLevel IN ('Endangered', 'Vulnerable');

SELECT * FROM Wildlife WHERE Habitat IN ('Rainforest', 'Grassland');

SELECT * FROM Wildlife WHERE SanctuaryName IN ('Bandipur', 'Kudremukh', 'Agumbe');

SELECT * FROM Wildlife WHERE YearDiscovered IN (1800, 1850, 1900);


-- not in operator
SELECT * FROM Wildlife WHERE Name NOT IN ('Peacock', 'Cobra');


SELECT * FROM Wildlife WHERE Habitat NOT IN ('Urban', 'Scrub');

SELECT * FROM Wildlife WHERE ThreatLevel NOT IN ('Least Concern');

SELECT * FROM Wildlife WHERE SanctuaryName NOT IN ('Bannerghatta', 'Jayamangali');

SELECT * FROM Wildlife WHERE YearDiscovered NOT IN (1800, 1850);


-- between operator
SELECT * FROM Wildlife WHERE Population BETWEEN 500 AND 3000;

SELECT * FROM Wildlife WHERE YearDiscovered BETWEEN 1800 AND 1850;

SELECT * FROM Wildlife WHERE WildlifeID BETWEEN 5 AND 15;

SELECT * FROM Wildlife WHERE Name BETWEEN 'A' AND 'K';

SELECT * FROM Wildlife WHERE SanctuaryName BETWEEN 'A' AND 'M';


-- not between operator
SELECT * FROM Wildlife WHERE Population NOT BETWEEN 1000 AND 6000;

SELECT * FROM Wildlife WHERE YearDiscovered NOT BETWEEN 1800 AND 1900;

SELECT * FROM Wildlife WHERE WildlifeID NOT BETWEEN 10 AND 20;

SELECT * FROM Wildlife WHERE Name NOT BETWEEN 'A' AND 'M';

SELECT * FROM Wildlife WHERE SanctuaryName NOT BETWEEN 'A' AND 'L';








