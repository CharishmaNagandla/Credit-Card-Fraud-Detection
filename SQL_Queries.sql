
CREATE DATABASE CR_FR;

USE CR_FR;

CREATE TABLE creditcard (
    Time FLOAT,
    V1 FLOAT,
    V2 FLOAT,
    V3 FLOAT,
    V4 FLOAT,
    V5 FLOAT,
    V6 FLOAT,
    V7 FLOAT,
    V8 FLOAT,
    V9 FLOAT,
    V10 FLOAT,
    V11 FLOAT,
    V12 FLOAT,
    V13 FLOAT,
    V14 FLOAT,
    V15 FLOAT,
    V16 FLOAT,
    V17 FLOAT,
    V18 FLOAT,
    V19 FLOAT,
    V20 FLOAT,
    V21 FLOAT,
    V22 FLOAT,
    V23 FLOAT,
    V24 FLOAT,
    V25 FLOAT,
    V26 FLOAT,
    V27 FLOAT,
    V28 FLOAT,
    Amount FLOAT,
    Class INT
);

-- Check which directory MySQL allows for file imports, since it restricts paths for security.

SHOW VARIABLES LIKE 'secure_file_priv';

-- Place your CSV file in the directory returned above before using LOAD DATA INFILE.


LOAD DATA INFILE 'C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\creditcard.csv'
INTO TABLE creditcard
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
IGNORE 1 ROWS;

-- Fraud rate by amount range
SELECT 
  CASE 
    WHEN Amount >= 0 AND Amount < 50 THEN '0-50'
    WHEN Amount >= 50 AND Amount < 100 THEN '50-100'
    WHEN Amount >= 100 AND Amount < 500 THEN '100-500'
    ELSE '500+' 
  END AS amount_range,
  AVG(Class) AS fraud_rate
FROM creditcard
GROUP BY amount_range;

-- Fraud count by hour
SELECT FLOOR(Time/3600)%24 AS hour, SUM(Class) AS fraud_count
FROM creditcard
GROUP BY hour;

-- Top suspicious amount+hour combinations
SELECT 
  FLOOR(Time/3600)%24 AS hour,
  CASE 
    WHEN Amount >= 0 AND Amount < 50 THEN '0-50'
    WHEN Amount >= 50 AND Amount < 100 THEN '50-100'
    ELSE '100+' 
  END AS amount_range,
  SUM(Class) AS fraud_count
FROM creditcard
GROUP BY amount_range, hour
ORDER BY fraud_count DESC
LIMIT 10;