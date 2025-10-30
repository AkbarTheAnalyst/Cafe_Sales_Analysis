/* ===========================================================
   Project: Cafe Sales Analysis
   Author: Muhammad Akbar Khan
   Purpose: Clean and prepare the raw Cafe Sales dataset
   =========================================================== */


/* ===========================================================
   STEP 0: CREATE RAW TABLE
   =========================================================== */
CREATE TABLE cafe_sales (
    transaction_id TEXT,
    item TEXT,
    quantity TEXT,
    price_per_unit TEXT,
    total_spent TEXT,
    payment_method TEXT,
    location TEXT,
    transaction_date TEXT
);

/* --- Create staging table from raw data --- */
CREATE TABLE cafe_sales_staging AS
SELECT DISTINCT *
FROM cafe_sales;


/* ===========================================================
   STEP 1: HANDLE INVALID OR UNKNOWN TEXT VALUES
   =========================================================== */

-- Replace blank or 'UNKNOWN' text values with NULL
UPDATE cafe_sales_staging
SET quantity = NULL
WHERE quantity = '' OR quantity = 'UNKNOWN';

UPDATE cafe_sales_staging
SET price_per_unit = NULL
WHERE price_per_unit = '' OR price_per_unit = 'UNKNOWN';

UPDATE cafe_sales_staging
SET total_spent = NULL
WHERE total_spent = '' OR total_spent = 'UNKNOWN';

UPDATE cafe_sales_staging
SET item = NULL
WHERE item = '' OR item = 'UNKNOWN';

UPDATE cafe_sales_staging
SET payment_method = NULL
WHERE payment_method = '' OR payment_method = 'UNKNOWN';

UPDATE cafe_sales_staging
SET location = NULL
WHERE location = '' OR location = 'UNKNOWN';

UPDATE cafe_sales_staging
SET transaction_date = NULL
WHERE transaction_date = '' OR transaction_date = 'UNKNOWN';


/* ===========================================================
   STEP 2: CONVERT DATA TYPES
   =========================================================== */
ALTER TABLE cafe_sales_staging
ALTER COLUMN quantity TYPE INTEGER USING quantity::INTEGER;

ALTER TABLE cafe_sales_staging
ALTER COLUMN price_per_unit TYPE NUMERIC USING price_per_unit::NUMERIC;

ALTER TABLE cafe_sales_staging
ALTER COLUMN total_spent TYPE NUMERIC USING total_spent::NUMERIC;

ALTER TABLE cafe_sales_staging
ALTER COLUMN transaction_date TYPE DATE USING transaction_date::DATE;


/* ===========================================================
   STEP 3: IMPUTE LOGICAL MISSING VALUES
   =========================================================== */

-- Fill quantity if total and price are available
UPDATE cafe_sales_staging
SET quantity = total_spent / price_per_unit
WHERE quantity IS NULL
  AND price_per_unit IS NOT NULL
  AND total_spent IS NOT NULL;

-- Fill price_per_unit if quantity and total are available
UPDATE cafe_sales_staging
SET price_per_unit = total_spent / quantity
WHERE quantity IS NOT NULL
  AND price_per_unit IS NULL
  AND total_spent IS NOT NULL;

-- Fill total_spent if quantity and price are available
UPDATE cafe_sales_staging
SET total_spent = quantity * price_per_unit
WHERE quantity IS NOT NULL
  AND price_per_unit IS NOT NULL
  AND total_spent IS NULL;


/* ===========================================================
   STEP 4: FILL MISSING CATEGORICAL VALUES
   =========================================================== */
UPDATE cafe_sales_staging SET item = 'Unknown' WHERE item IS NULL;
UPDATE cafe_sales_staging SET payment_method = 'Unknown' WHERE payment_method IS NULL;
UPDATE cafe_sales_staging SET location = 'Unknown' WHERE location IS NULL;


/* ===========================================================
   STEP 5: VALIDATION SUMMARY
   =========================================================== */
SELECT
    COUNT(*) AS total_rows,
    COUNT(transaction_id) AS transaction_id_filled,
    COUNT(item) AS item_filled,
    COUNT(quantity) AS quantity_filled,
    COUNT(price_per_unit) AS price_per_unit_filled,
    COUNT(total_spent) AS total_spent_filled,
    COUNT(payment_method) AS payment_method_filled,
    COUNT(location) AS location_filled,
    COUNT(transaction_date) AS transaction_date_filled,
    COUNT(*) - COUNT(transaction_id) AS transaction_id_nulls,
    COUNT(*) - COUNT(item) AS item_nulls,
    COUNT(*) - COUNT(quantity) AS quantity_nulls,
    COUNT(*) - COUNT(price_per_unit) AS price_per_unit_nulls,
    COUNT(*) - COUNT(total_spent) AS total_spent_nulls,
    COUNT(*) - COUNT(payment_method) AS payment_method_nulls,
    COUNT(*) - COUNT(location) AS location_nulls,
    COUNT(*) - COUNT(transaction_date) AS transaction_date_nulls
FROM cafe_sales_staging;


/* ===========================================================
   STEP 6: CREATE CLEANED FINAL TABLE
   =========================================================== */
DROP TABLE IF EXISTS cafe_sales_cleaned;

CREATE TABLE cafe_sales_cleaned AS
SELECT *
FROM cafe_sales_staging;

SELECT * FROM cafe_sales_cleaned LIMIT 10;
