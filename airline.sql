CREATE DATABASE airlineDB;
USE airlineDB;

-- creating table according to the file 
CREATE TABLE flights (
    idx INT PRIMARY KEY,
    airline VARCHAR(50),
    flight VARCHAR(20),
    source_city VARCHAR(50),
    departure_time VARCHAR(50),
    stops VARCHAR(20),
    arrival_time VARCHAR(50),
    destination_city VARCHAR(50),
    class VARCHAR(20),
    duration DECIMAL(4,2),
    days_left INT,
    price INT
);




USE airlineDB;
-- to download the data in most fastes 100x then manually importing 
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/airlines_flights_data.csv'
INTO TABLE flights
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(idx, airline, flight, source_city, departure_time, stops, arrival_time, destination_city, class, duration, days_left, price);

-- Show first 10 rows
SELECT * FROM flights LIMIT 10;

-- Total number of flights
SELECT COUNT(*) AS total_flights FROM flights;

-- Distinct airlines
SELECT DISTINCT airline FROM flights;

-- Flights from Delhi to Mumbai under Rs 6000
SELECT * FROM flights
WHERE source_city = 'Delhi' 
  AND destination_city = 'Mumbai' 
  AND price < 6000;

-- Only Morning flights
SELECT * FROM flights
WHERE departure_time = 'Morning';



-- Aggregrations 
-- Average price per airline
SELECT airline, AVG(price) AS avg_price
FROM flights
GROUP BY airline;

-- Minimum & maximum price per airline
SELECT airline, MIN(price) AS cheapest, MAX(price) AS most_expensive
FROM flights
GROUP BY airline;

-- Sorting
-- Top 5 most expensive flights
SELECT * FROM flights
ORDER BY price DESC
LIMIT 5;


-- Shortest flights (by duration)
SELECT * FROM flights
ORDER BY duration ASC
LIMIT 5;

-- advanced analysis 
-- Airline with most flights
SELECT airline, COUNT(*) AS total_flights
FROM flights
GROUP BY airline
ORDER BY total_flights DESC
LIMIT 1;

-- Average duration by travel class
SELECT class, AVG(duration) AS avg_duration
FROM flights
GROUP BY class;

-- Which city pair (source → destination) has the highest average price?
SELECT source_city, destination_city, AVG(price) AS avg_price
FROM flights
GROUP BY source_city, destination_city
ORDER BY avg_price DESC
LIMIT 5;

-- Summary stats
SELECT COUNT(*) AS total_flights, AVG(price) AS avg_price, MIN(price) AS min_price, MAX(price) AS max_price
FROM flights;


-- List of airlines and how many flights they operate
SELECT airline, COUNT(*) AS total_flights
FROM flights
GROUP BY airline
ORDER BY total_flights DESC;

-- Top source and destination cities
SELECT source_city, COUNT(*) AS total_departures
FROM flights
GROUP BY source_city
ORDER BY total_departures DESC;







