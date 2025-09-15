-- Use the database
USE CleaningData;
GO

-----------------------------
-- 1. cleaning airports
-----------------------------
SELECT 
    airport_code,
    LTRIM(RTRIM(airport_name)) AS airport_name_clean,
    CASE 
        WHEN airport_city IN ('nyc','ch') THEN 'Chicago'
        WHEN airport_city = 'fl' THEN 'Florida'
        WHEN airport_city = 'Caalifornia' THEN 'California'
        ELSE airport_city
    END AS airport_city_clean,
    CASE 
        WHEN airport_state IN ('Ilynois') THEN 'Illinois'
        WHEN airport_state IN ('Tejas') THEN 'Texas'
        WHEN airport_state IN ('Californiaa') THEN 'California'
        WHEN airport_state IN ('Fl','FL') THEN 'Florida'
        ELSE airport_state
    END AS airport_state_clean
FROM airports;

-----------------------------
-- 2. cleaning carriers
-----------------------------
SELECT 
    LTRIM(RTRIM(code)) AS carrier_code,
    LTRIM(RTRIM(REPLACE(name,'.',''))) AS carrier_name_clean
FROM carriers;

-----------------------------
-- 3. تنظيف flight_statistics
-----------------------------
SELECT 
    RIGHT('000000000' + registration_code, 9) AS registration_code_clean,
    airport_code,
    carrier_code,
    ISNULL(canceled,0) AS canceled,
    ISNULL(on_time,0) AS on_time,
    ISNULL(delayed,0) AS delayed,
    ISNULL(diverted,0) AS diverted,
    LTRIM(RTRIM(statistician_name)) AS statistician_name_clean,
    LTRIM(RTRIM(statistician_surname)) AS statistician_surname_clean,
    CAST(registration_date AS date) AS registration_date_clean
FROM flight_statistics;

-----------------------------
-- 4. cleaning paper_shop_daily_sales
-----------------------------
SELECT 
    product_name,
    units,
    CAST(year_of_sale AS int) AS year_clean,
    CAST(month_of_sale AS int) AS month_clean,
    CAST(day_of_sale AS int) AS day_clean,
    vendor_id,
    client_id
FROM paper_shop_daily_sales;
