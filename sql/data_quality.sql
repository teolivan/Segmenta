# Query to check the quality of the data in the raw_transactions table
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT invoice_id) AS unique_invoices,
    COUNT(DISTINCT customer_id) AS unique_customers,
    COUNT(DISTINCT stock_code) AS unique_products,
    COUNT(DISTINCT country) AS unique_countries,
    MIN(invoice_date) AS earliest_date,
    MAX(invoice_date) AS latest_date
FROM public.raw_transactions;

# Query to check for missing values in the raw_transactions table
SELECT
    COUNT(*) - COUNT(invoice_id) AS missing_invoice_id,
    COUNT(*) - COUNT(stock_code) AS missing_stock_code,
    COUNT(*) - COUNT(description) AS missing_description,
    COUNT(*) - COUNT(quantity) AS missing_quantity,
    COUNT(*) - COUNT(invoice_date) AS missing_invoice_date,
    COUNT(*) - COUNT(unit_price) AS missing_unit_price,
    COUNT(*) - COUNT(customer_id) AS missing_customer_id,
    COUNT(*) - COUNT(country) AS missing_country
FROM public.raw_transactions;

# Query to check for missing customer_id values in the raw_transactions table
SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (
        WHERE customer_id IS NULL
    ) AS missing_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE customer_id IS NULL
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS missing_percentage
FROM public.raw_transactions;

# Query to check for duplicate records in the raw_transactions table
SELECT
    invoice_id,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country,
    COUNT(*) AS occurrences
FROM public.raw_transactions
GROUP BY
    invoice_id,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

# Query to check for cancelled invoices in the raw_transactions table
SELECT
    COUNT(*) AS cancelled_records,
    COUNT(DISTINCT invoice_id) AS cancelled_invoices
FROM public.raw_transactions
WHERE invoice_id ILIKE 'C%';

# Query to check for negative or zero values in the raw_transactions table
SELECT
    COUNT(*) FILTER (
        WHERE quantity < 0
    ) AS negative_quantity,

    COUNT(*) FILTER (
        WHERE quantity = 0
    ) AS zero_quantity,

    COUNT(*) FILTER (
        WHERE unit_price < 0
    ) AS negative_price,

    COUNT(*) FILTER (
        WHERE unit_price = 0
    ) AS zero_price

FROM public.raw_transactions;

# Query to check for outliers in the raw_transactions table
SELECT
    MIN(quantity) AS min_quantity,
    MAX(quantity) AS max_quantity,
    AVG(quantity) AS avg_quantity,
    STDDEV(quantity) AS std_quantity,

    MIN(unit_price) AS min_price,
    MAX(unit_price) AS max_price,
    AVG(unit_price) AS avg_price,
    STDDEV(unit_price) AS std_price

FROM public.raw_transactions;

# Query to check for statistical measures in the raw_transactions table
SELECT
    MIN(quantity) AS min_quantity,
    MAX(quantity) AS max_quantity,
    ROUND(AVG(quantity)::numeric, 2) AS mean,
    PERCENTILE_CONT(0.5) WITHIN GROUP (
        ORDER BY quantity
    ) AS median,
    ROUND(STDDEV(quantity)::numeric, 2) AS std_dev,
    PERCENTILE_CONT(0.25) WITHIN GROUP (
        ORDER BY quantity
    ) AS q1,
    PERCENTILE_CONT(0.75) WITHIN GROUP (
        ORDER BY quantity
    ) AS q3,
    PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY quantity)
    - PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY quantity)
        AS iqr,
    MAX(quantity) - MIN(quantity) AS range
FROM public.raw_transactions;

# Query to check for statistical measures in the raw_transactions table 
SELECT
    MIN(unit_price) AS min_price,
    MAX(unit_price) AS max_price,
    ROUND(AVG(unit_price)::numeric, 2) AS mean,
    PERCENTILE_CONT(0.5) WITHIN GROUP (
        ORDER BY unit_price
    ) AS median,
    ROUND(STDDEV(unit_price)::numeric, 2) AS std_dev,
    PERCENTILE_CONT(0.25) WITHIN GROUP (
        ORDER BY unit_price
    ) AS q1,
    PERCENTILE_CONT(0.75) WITHIN GROUP (
        ORDER BY unit_price
    ) AS q3,
    PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY unit_price)
    - PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY unit_price)
        AS iqr,
    ROUND((MAX(unit_price) - MIN(unit_price))::numeric, 2)
        AS range
FROM public.raw_transactions;