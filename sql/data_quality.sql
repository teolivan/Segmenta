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

# Query to check for data quality issues in the raw_transactions table
SELECT
    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE customer_id IS NULL
    ) AS dq_001_missing_customer_ids,

    COUNT(*) FILTER (
        WHERE description IS NULL
        OR TRIM(description) = ''
    ) AS dq_002_missing_descriptions,

    COUNT(*) - COUNT(DISTINCT ROW(
        invoice_id,
        stock_code,
        description,
        quantity,
        invoice_date,
        unit_price,
        customer_id,
        country
    )) AS dq_003_duplicate_records,

    COUNT(*) FILTER (
        WHERE invoice_id ILIKE 'C%'
    ) AS dq_004_cancelled_transactions,

    COUNT(*) FILTER (
        WHERE quantity < 0
    ) AS dq_005_negative_quantities,

    COUNT(*) FILTER (
        WHERE quantity = 0
    ) AS dq_006_zero_quantities,

    COUNT(*) FILTER (
        WHERE unit_price < 0
    ) AS dq_007_negative_prices,

    COUNT(*) FILTER (
        WHERE unit_price = 0
    ) AS dq_008_zero_prices

FROM public.raw_transactions;


WITH quartiles AS (
    SELECT
        PERCENTILE_CONT(0.25) WITHIN GROUP (
            ORDER BY quantity
        ) AS quantity_q1,

        PERCENTILE_CONT(0.75) WITHIN GROUP (
            ORDER BY quantity
        ) AS quantity_q3,

        PERCENTILE_CONT(0.25) WITHIN GROUP (
            ORDER BY unit_price
        ) AS price_q1,

        PERCENTILE_CONT(0.75) WITHIN GROUP (
            ORDER BY unit_price
        ) AS price_q3

    FROM public.raw_transactions
),

bounds AS (
    SELECT
        quantity_q1 - 1.5 * (quantity_q3 - quantity_q1)
            AS quantity_lower,

        quantity_q3 + 1.5 * (quantity_q3 - quantity_q1)
            AS quantity_upper,

        price_q1 - 1.5 * (price_q3 - price_q1)
            AS price_lower,

        price_q3 + 1.5 * (price_q3 - price_q1)
            AS price_upper

    FROM quartiles
)

# Query to check for outliers in the raw_transactions table based on IQR method
SELECT
    COUNT(*) FILTER (
        WHERE quantity < quantity_lower
        OR quantity > quantity_upper
    ) AS quantity_outliers,

    COUNT(*) FILTER (
        WHERE unit_price < price_lower
        OR unit_price > price_upper
    ) AS price_outliers,

    COUNT(*) FILTER (
        WHERE quantity < quantity_lower
        OR quantity > quantity_upper
        OR unit_price < price_lower
        OR unit_price > price_upper
    ) AS total_affected_records

FROM public.raw_transactions
CROSS JOIN bounds;

# Query to check for invoices with multiple customers in the raw_transactions table
SELECT
    invoice_id,
    COUNT(DISTINCT customer_id) AS customer_count
FROM public.raw_transactions
GROUP BY invoice_id
HAVING COUNT(DISTINCT customer_id) > 1
ORDER BY customer_count DESC;

# Query to check for products with multiple descriptions in the raw_transactions table
SELECT 
    stock_code,
    COUNT(DISTINCT description) AS description_count
FROM public.raw_transactions
GROUP BY stock_code
HAVING COUNT(DISTINCT description) > 1
ORDER BY description_count DESC;

# Query to check for invoices with invalid formats in the raw_transactions table
SELECT
    invoice_id,
    COUNT(*) AS affected_records
FROM public.raw_transactions
WHERE invoice_id !~* '^C?[0-9]{6}$'
GROUP BY invoice_id
ORDER BY affected_records DESC;

#  Query to check for stock codes with invalid formats in the raw_transactions table
SELECT
    stock_code,
    COUNT(*) AS affected_records
FROM public.raw_transactions
WHERE stock_code !~* '^[0-9]{5}[A-Z]*$'
GROUP BY stock_code
ORDER BY affected_records DESC;

# Query to check for customer IDs with invalid formats in the raw_transactions table
SELECT
    customer_id,
    COUNT(*) AS affected_records
FROM public.raw_transactions
WHERE customer_id IS NOT NULL
AND customer_id::text !~ '^[0-9]{5}$'
GROUP BY customer_id
ORDER BY affected_records DESC;

# Query to check for invoice dates outside the expected period in the raw_transactions table    
SELECT
    MIN(invoice_date) AS earliest_date,
    MAX(invoice_date) AS latest_date,

    COUNT(*) FILTER (
        WHERE invoice_date IS NULL
    ) AS missing_dates,

    COUNT(*) FILTER (
        WHERE invoice_date < '2009-12-01'
        OR invoice_date >= '2011-12-10'
    ) AS dates_outside_expected_period

FROM public.raw_transactions;

# Query to check for the number of transactions and unique customers per country in the raw_transactions table
SELECT
    country,
    COUNT(*) AS transaction_count,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM public.raw_transactions
GROUP BY country
ORDER BY transaction_count DESC;

# Query to check for products with multiple descriptions in the raw_transactions table
SELECT
    stock_code,
    COUNT(DISTINCT UPPER(TRIM(description)))
        AS unique_descriptions,

    ARRAY_AGG(DISTINCT description)
        AS descriptions,

    COUNT(*) AS affected_records

FROM public.raw_transactions
WHERE description IS NOT NULL
AND TRIM(description) <> ''
GROUP BY stock_code

HAVING COUNT(DISTINCT UPPER(TRIM(description))) > 1

ORDER BY unique_descriptions DESC;

# Query to check for products with inconsistent descriptions in the raw_transactions table
WITH inconsistent_products AS (
    SELECT stock_code
    FROM public.raw_transactions
    WHERE description IS NOT NULL
    AND TRIM(description) <> ''
    GROUP BY stock_code
    HAVING COUNT(
        DISTINCT UPPER(TRIM(description))
    ) > 1
)

SELECT
    COUNT(DISTINCT r.stock_code) AS affected_products,
    COUNT(*) AS affected_records
FROM public.raw_transactions r
JOIN inconsistent_products p
    ON r.stock_code = p.stock_code;

# Query to check for invoices with multiple customers in the raw_transactions table
SELECT
    invoice_id,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ARRAY_AGG(DISTINCT customer_id) AS customer_ids,
    COUNT(*) AS affected_records
FROM public.raw_transactions
WHERE invoice_id IS NOT NULL
GROUP BY invoice_id
HAVING COUNT(DISTINCT customer_id) > 1
ORDER BY unique_customers DESC;

#  Query to check for cancelled invoices with negative, positive, or zero quantities in the raw_transactions table
SELECT
    COUNT(*) FILTER (
        WHERE invoice_id ILIKE 'C%'
        AND quantity < 0
    ) AS cancelled_negative_quantity,

    COUNT(*) FILTER (
        WHERE invoice_id ILIKE 'C%'
        AND quantity > 0
    ) AS cancelled_positive_quantity,

    COUNT(*) FILTER (
        WHERE invoice_id ILIKE 'C%'
        AND quantity = 0
    ) AS cancelled_zero_quantity,

    COUNT(*) FILTER (
        WHERE invoice_id NOT ILIKE 'C%'
        AND quantity < 0
    ) AS non_cancelled_negative_quantity

FROM public.raw_transactions;

# Query to check for outliers in the raw_transactions table based on IQR method for quantity, unit_price, and transaction_value
WITH feature_values AS (
    SELECT
        'quantity' AS feature,
        quantity::double precision AS value
    FROM public.raw_transactions

    UNION ALL

    SELECT
        'unit_price' AS feature,
        unit_price::double precision AS value
    FROM public.raw_transactions

    UNION ALL

    SELECT
        'transaction_value' AS feature,
        quantity::double precision * unit_price AS value
    FROM public.raw_transactions
),

quartiles AS (
    SELECT
        feature,
        PERCENTILE_CONT(0.25) WITHIN GROUP (
            ORDER BY value
        ) AS q1,
        PERCENTILE_CONT(0.75) WITHIN GROUP (
            ORDER BY value
        ) AS q3
    FROM feature_values
    GROUP BY feature
),

bounds AS (
    SELECT
        feature,
        q1,
        q3,
        q3 - q1 AS iqr,
        q1 - 1.5 * (q3 - q1) AS lower_bound,
        q3 + 1.5 * (q3 - q1) AS upper_bound
    FROM quartiles
)

SELECT
    b.feature,

    ROUND(b.q1::numeric, 2) AS q1,
    ROUND(b.q3::numeric, 2) AS q3,
    ROUND(b.iqr::numeric, 2) AS iqr,

    ROUND(b.lower_bound::numeric, 2) AS lower_bound,
    ROUND(b.upper_bound::numeric, 2) AS upper_bound,

    COUNT(*) FILTER (
        WHERE f.value < b.lower_bound
    ) AS lower_outliers,

    COUNT(*) FILTER (
        WHERE f.value > b.upper_bound
    ) AS upper_outliers,

    COUNT(*) FILTER (
        WHERE f.value < b.lower_bound
        OR f.value > b.upper_bound
    ) AS potential_outliers,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE f.value < b.lower_bound
            OR f.value > b.upper_bound
        ) / NULLIF(COUNT(f.value), 0),
        2
    ) AS outlier_percentage

FROM feature_values f
JOIN bounds b ON f.feature = b.feature

GROUP BY
    b.feature,
    b.q1,
    b.q3,
    b.iqr,
    b.lower_bound,
    b.upper_bound

ORDER BY b.feature;

# Query to check for duplicate records in the raw_transactions table and calculate the percentage of duplicates
WITH duplicate_groups AS (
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
),

duplicate_summary AS (
    SELECT
        COUNT(*) AS duplicate_groups,
        COALESCE(SUM(occurrences - 1), 0)
            AS excess_duplicate_records
    FROM duplicate_groups
),

total_summary AS (
    SELECT COUNT(*) AS total_records
    FROM public.raw_transactions
)

SELECT
    t.total_records,
    d.duplicate_groups,
    d.excess_duplicate_records,

    ROUND(
        100.0 * d.excess_duplicate_records
        / NULLIF(t.total_records, 0),
        2
    ) AS duplicate_percentage

FROM total_summary t
CROSS JOIN duplicate_summary d;

# Query to check for cancelled invoices and their quantities in the raw_transactions table
SELECT
    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE invoice_id ILIKE 'C%'
    ) AS cancelled_records,

    COUNT(DISTINCT invoice_id) FILTER (
        WHERE invoice_id ILIKE 'C%'
    ) AS unique_cancelled_invoices,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE invoice_id ILIKE 'C%'
        ) / COUNT(*),
        2
    ) AS cancellation_percentage,

    COUNT(*) FILTER (
        WHERE quantity < 0
    ) AS negative_quantity_records,

    COUNT(*) FILTER (
        WHERE invoice_id ILIKE 'C%'
        AND quantity < 0
    ) AS cancelled_negative_quantity,

    COUNT(*) FILTER (
        WHERE invoice_id ILIKE 'C%'
        AND quantity > 0
    ) AS cancelled_positive_quantity,

    COUNT(*) FILTER (
        WHERE invoice_id ILIKE 'C%'
        AND quantity = 0
    ) AS cancelled_zero_quantity,

    COUNT(*) FILTER (
        WHERE invoice_id NOT ILIKE 'C%'
        AND quantity < 0
    ) AS non_cancelled_negative_quantity

FROM public.raw_transactions;