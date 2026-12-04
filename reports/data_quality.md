# Segmenta — Data Quality Assessment Report

## 1. Report Information

| Property | Details |
|---|---|
| Project | Segmenta |
| Author | Olivia von Schilling |
| Dataset | UCI Online Retail II |
| Methodology | CRISP-DM |
| Phase | Data Understanding |
| Date | TBD |
| Version | 1.0 |
| Status | In Progress |

## 2. Executive Summary

This report presents the initial data quality assessment
conducted for Segmenta, a customer intelligence and
predictive analytics platform.

The purpose of this assessment is to evaluate the quality,
completeness, consistency and reliability of the dataset
before performing data preprocessing, exploratory data
analysis and machine learning.

### Key Findings

- **Missing customer identifiers:** Missing customer IDs
  represent an important limitation for customer-level
  analytics, particularly customer segmentation, churn
  prediction and customer lifetime value estimation.

- **Potential duplicate records:** Duplicate observations
  require investigation to prevent the potential
  overestimation of revenue, transaction frequency and
  customer purchasing behaviour.

- **Returns and cancellations:** Cancelled transactions
  and negative quantities require appropriate classification
  to distinguish legitimate business events from potential
  data quality issues.

- **Numerical variability:** Transaction quantities and
  unit prices exhibit substantial variability and extreme
  values, requiring contextual investigation and
  task-specific outlier treatment.

- **Product description consistency:** A total of 1,212
  product identifiers are associated with multiple
  descriptions, affecting 419,803 transaction records.
  This represents a significant consistency concern for
  product-level analysis and reporting.

- **Customer identifier consistency:** No format violations
  were identified among non-null customer identifiers.

- **Invoice-to-customer consistency:** No invoices were
  associated with multiple distinct non-null customer
  identifiers, supporting the reliability of customer-level
  transaction attribution.

- **Structural consistency:** A limited number of
  non-standard identifiers and potential temporal and
  logical exceptions require further investigation.

- **Potential sources of bias:** Missing customer
  identifiers, geographic concentration, historical
  purchasing behaviour and the limited observation period
  may influence the representativeness and generalizability
  of analytical results.

- **Data preservation:** Statistical outliers and
  non-standard transactions should not automatically
  be removed, as they may represent legitimate and
  valuable business information.

### Overall Data Quality Assessment

**Overall Data Quality Rating: Moderate**

**Analytical Suitability: Conditionally Suitable**

The data quality assessment indicates that the Online
Retail II dataset provides a valuable foundation for
customer intelligence and predictive analytics.

The dataset demonstrates satisfactory structural and
relational consistency in several areas, particularly
customer identifier formats and invoice-to-customer
relationships.

However, missing customer identifiers, potential duplicate
records, product description inconsistencies, extreme
numerical observations and transaction classification
challenges represent important data quality considerations.

These issues may influence the accuracy, reliability
and interpretability of downstream analytical results
if they are not appropriately addressed.

Despite the identified limitations, the dataset remains
conditionally suitable for the primary objectives of
the Segmenta project, including:

- Customer segmentation.
- RFM analysis.
- Customer churn prediction.
- Customer lifetime value estimation.
- Revenue analysis and forecasting.
- Product performance analysis.

The identified data quality issues do not necessarily
prevent further analysis. However, they require a
systematic and reproducible preprocessing strategy
that considers the specific requirements of each
analytical task.

The preprocessing stage will prioritize data integrity,
business context, information preservation and the
mitigation of potential analytical bias.

All preprocessing decisions will be documented,
implemented through reproducible SQL and Python
workflows, and evaluated through post-preprocessing
data quality validation.

The dataset is therefore considered suitable for
progression to the preprocessing stage, subject to
the investigation and treatment of the identified
data quality issues.

## 3. Dataset Description

The dataset used in this project is the Online Retail II
dataset from the UCI Machine Learning Repository.

It contains historical transactional data from a UK-based
online retailer between December 2009 and December 2011.

Source:
[UCI Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii)

### 3.1 Dataset Overview

| Metric | Result |
|---|---:|
| Total records | 1067371 |
| Number of features | 8 (invoice_id, stock_code, description, quantity, invoice_date, unit_price, customer_id, country) |
| Unique invoices | 53628 |
| Unique customers | 5942 |
| Unique products | 5305 |
| Unique countries | 43 |
| Earliest transaction | 2009-12-01 07:45:00 |
| Latest transaction | 2011-12-09 12:50:00 |

### 3.2 Data Dictionary

| Feature | Expected Type | Description |
|---|---|---|
| invoice_id | String (text) | Invoice identifier |
| stock_code | String (text) | Product identifier |
| description | String (text) | Product description |
| quantity | Integer (bigint) | Number of units |
| invoice_date | Timestamp (timestamp without time zone) | Transaction date and time |
| unit_price | Numeric (double precision) | Unit price in GBP |
| customer_id | Integer (bigint) | Customer identifier |
| country | String (text) | Customer country |

## 4. Assessment Methodology

The assessment is conducted using PostgreSQL and Python.

The original dataset is preserved in the raw_transactions
table to ensure reproducibility and data integrity.

The following data quality dimensions are evaluated:

- Completeness
- Uniqueness
- Validity
- Consistency
- Accuracy, where verifiable
- Suitability for downstream analysis

### Tools

- PostgreSQL
- SQL
- Python
- pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook

### Reproducibility

- SQL queries: `sql/data_quality.sql`
- Notebook: `notebooks/01_data_understanding.ipynb`
- Source table: `public.raw_transactions`

## 5. Missing Value Analysis

### 5.2 Visualization

#### Figure 5.1 — Missing Value Distribution

![Missing Value Distribution](image.png)

The visualization illustrates the distribution of missing
values across the dataset features, highlighting customer_id
as the feature with the highest proportion of missing values.

### 5.3 Interpretation

The missing value assessment indicates that six of the eight
original dataset features are fully populated.

Missing values were identified in two features:

- customer_id: 243,007 missing values (22.76%).
- description: 4,382 missing values (0.41%).

The customer_id feature presents the most significant
completeness concern, with more than one-fifth of all
transaction records lacking a customer identifier.

Missing customer identifiers may represent anonymous
purchases, unregistered customers or incomplete transaction
recording. However, the underlying cause cannot be
determined from the available information alone.

The description feature exhibits a relatively low
proportion of missing values. Since stock_code contains
no missing values, product identification remains possible
through the existing product identifiers.

Overall, the dataset demonstrates satisfactory completeness
across most features. However, the substantial proportion
of missing customer identifiers represents an important
limitation for customer-level analytics.

### 5.4 Business and Analytical Impact

The impact of missing values varies depending on the
analytical objective and the importance of the affected
features.

| Analytical Task | Impact | Severity |
|---|---|---|
| Customer segmentation | Transactions without customer identifiers cannot be attributed to individual customers. | High |
| RFM analysis | Recency, frequency and monetary values cannot be calculated reliably for unidentified customers. | High |
| Customer churn prediction | Missing identifiers prevent the construction of individual customer purchasing histories. | High |
| Customer lifetime value estimation | Unidentified transactions cannot be attributed to individual customer lifetime spending. | High |
| Revenue analysis | Transactions with missing customer identifiers can still contribute to aggregate revenue calculations if otherwise valid. | Low |
| Revenue forecasting | Missing customer identifiers have limited direct impact on aggregate time-series forecasting. | Low |
| Product performance analysis | Missing descriptions may reduce product interpretability, although stock codes remain available. | Low |
| Geographic analysis | Country-level transaction analysis remains possible because country values are complete. | Low |

#### Potential Selection Bias

Excluding transactions with missing customer identifiers
may introduce selection bias if unidentified customers
exhibit different purchasing characteristics from
identified customers.

For example, differences may exist in:

- Average transaction value.
- Purchase quantities.
- Product preferences.
- Geographic distribution.
- Seasonal purchasing patterns.
- Return and cancellation behaviour.

These differences should be investigated before drawing
conclusions about the broader customer population.

Customer-level analytical findings should therefore be
interpreted as representative of identifiable customers,
rather than necessarily representing the entire customer
population.

### 5.5 Proposed Treatment

Missing values will be addressed using task-specific
preprocessing strategies rather than applying a universal
record removal approach.

| Feature | Missing Count | Missing Percentage | Proposed Treatment |
|---|---:|---:|---|
| customer_id | 243,007 | 22.76% | Exclude unresolved records from customer-level analytical datasets while retaining eligible transactions for aggregate analysis. |
| description | 4,382 | 0.41% | Attempt recovery using corresponding stock codes and validated product descriptions. |
| invoice_id | 0 | 0.00% | No treatment required for missing values. |
| stock_code | 0 | 0.00% | No treatment required for missing values. |
| quantity | 0 | 0.00% | No treatment required for missing values. |
| invoice_date | 0 | 0.00% | No treatment required for missing values. |
| unit_price | 0 | 0.00% | No treatment required for missing values. |
| country | 0 | 0.00% | No treatment required for missing values. |

#### Missing Customer Identifiers

Transactions with missing customer identifiers will be
retained within the original raw data layer.

Before exclusion from customer-level analytical datasets,
the possibility of recovering missing customer identifiers
through verified invoice-to-customer relationships will
be investigated.

Where customer identifiers cannot be reliably recovered,
affected records will be excluded from:

- Customer segmentation.
- RFM analysis.
- Customer churn prediction.
- Customer lifetime value estimation.

Otherwise valid transactions with missing customer
identifiers may still be included in:

- Aggregate revenue analysis.
- Revenue forecasting.
- Product performance analysis.
- Geographic transaction analysis.
- Seasonal trend analysis.

Artificial customer identifiers will not be generated,
as this could create misleading customer relationships
and purchasing histories.

#### Missing Product Descriptions

Missing product descriptions will be investigated using
the corresponding stock_code values.

Where a reliable product description can be established
from other transactions associated with the same stock
code, the missing description may be recovered.

However, existing product description inconsistencies
must be considered before implementing this approach.

Where a description cannot be reliably determined,
the original missing value will be preserved and an
appropriate placeholder, such as "Unknown Product",
may be used for reporting purposes.

#### Missing Value Indicators

Additional indicator features may be introduced during
preprocessing to improve traceability:

- is_customer_id_missing
- is_description_missing
- is_customer_id_recovered
- is_description_recovered

These indicators will support data quality monitoring,
preprocessing validation and sensitivity analysis.

### 5.6 Justification

The proposed missing value treatment strategy prioritizes
data preservation, analytical reliability and the
mitigation of potential selection bias.

Removing all transactions containing missing customer
identifiers would result in the exclusion of 243,007
transaction records, representing 22.76% of the original
dataset.

Such an approach could unnecessarily reduce the available
information and potentially distort aggregate revenue,
product performance and purchasing trend analysis.

Conversely, assigning artificial customer identifiers
without reliable supporting information could introduce
incorrect customer relationships and compromise the
validity of customer-level analytical results.

Missing product descriptions represent a comparatively
minor completeness issue because product identifiers
remain available for all transaction records.

Recovering descriptions through validated stock code
relationships may improve product interpretability
without unnecessarily excluding transaction records.

Therefore, the selected approach prioritizes:

1. Preservation of original transaction records.
2. Reliable recovery of missing information where possible.
3. Task-specific exclusion of unresolved observations.
4. Prevention of artificial customer relationships.
5. Mitigation of potential selection bias.
6. Reproducibility and transparency.

The effectiveness of the selected treatments will be
evaluated through post-preprocessing validation and
comparisons between the original and processed datasets.

All implemented missing value treatment decisions will
be documented in the Data Cleaning Decision Log.

## 6. Duplicate Record Analysis

### 6.1 Results

| Metric | Result |
|---|---:|
| Total records | 1,067,371 |
| Duplicate groups | 32,907 |
| Records belonging to duplicate groups | 67,242 |
| Excess duplicate records | 34,335 |
| Duplicate percentage | 3.22% |
| Potential records after deduplication | 1,033,036 |

Excess duplicate records are defined as the number of
identical rows beyond the first occurrence in each group.

The duplicate percentage represents the proportion of
excess duplicate records relative to the total number
of transaction records.

### 6.2 Interpretation

The duplicate record assessment identified 32,907 groups
of identical transaction records, containing a total of
67,242 observations.

Of these observations, 34,335 were classified as excess
duplicate records, representing approximately 3.22%
of the original dataset.

If all excess duplicate records were removed, the dataset
would contain 1,033,036 transaction records.

Although the proportion of potential duplicates is
relatively limited, the absolute number of affected
records is substantial and may influence downstream
analytical results.

Potential analytical consequences include:

- Overestimation of revenue.
- Overestimation of product quantities sold.
- Inflated customer monetary values.
- Distorted customer purchasing behaviour.
- Inaccurate customer lifetime value estimates.
- Distorted customer segmentation results.
- Biased predictive model features.

However, identical transaction records do not necessarily
represent erroneous duplicates. Some observations may
represent legitimate repeated purchases of identical
products within the same invoice.

The absence of a unique transaction-line identifier
limits the ability to conclusively distinguish legitimate
repeated transactions from erroneous duplicates.

Further investigation is therefore required before
implementing duplicate removal.

### 6.3 Proposed Treatment

Potential duplicate records will be investigated using
all eight original dataset features.

The proposed treatment strategy includes:

| Duplicate Category | Proposed Treatment |
|---|---|
| Confirmed erroneous duplicates | Retain one occurrence and remove excess records. |
| Legitimate repeated transaction lines | Retain all observations. |
| Duplicate cancelled transactions | Investigate and classify according to business context. |
| Duplicate administrative transactions | Investigate before removal. |
| Unresolved potential duplicates | Flag and evaluate through sensitivity analysis. |

The following steps will be implemented during preprocessing:

1. Identify exact duplicate groups.
2. Investigate the characteristics of duplicate records.
3. Calculate their potential monetary impact.
4. Evaluate their distribution across customers, products
   and transaction periods.
5. Compare analytical results with and without excess
   duplicate records.
6. Implement and document the selected treatment.
7. Perform post-preprocessing validation.

All original transaction records will be preserved
within the raw data layer.

### 6.4 Justification

The identification of 34,335 excess duplicate records
highlights a potential data uniqueness concern.

Although these records represent only 3.22% of the
original dataset, their analytical impact may be
disproportionately large if they are concentrated
among high-value transactions, particular customers
or specific products.

Retaining erroneous duplicates may distort revenue,
product demand and customer monetary values, reducing
the reliability of downstream analytical results.

Conversely, automatically removing all identical
transaction records may introduce information loss
if some observations represent legitimate business
transactions.

The proposed treatment therefore prioritizes:

- Data integrity.
- Information preservation.
- Business context.
- Analytical reliability.
- Mitigation of potential bias.
- Reproducibility and transparency.

Sensitivity analysis will be used to evaluate the
impact of alternative duplicate treatment strategies.

The effectiveness of the selected approach will be
assessed by comparing relevant analytical metrics
before and after preprocessing.

All implemented decisions will be documented in the
Data Cleaning Decision Log.

## 7. Cancelled Transactions and Returns

There are both cancelled records as well as invoices present in the dataset.

## 7. Cancelled Transactions and Returns

The dataset contains both standard and cancelled
transaction records, as well as observations with
negative quantities.

The purpose of this assessment is to investigate
the frequency, consistency and analytical implications
of cancellations, returns and other transaction
adjustments.

### 7.1 Results

| Metric | Result |
|---|---:|
| Total transaction records | 1,067,371 |
| Cancelled transaction records | 19,494 |
| Unique cancelled invoices | 8,293 |
| Cancellation record percentage | 1.83% |
| Non-cancelled transaction records | 1,047,877 |
| Records with negative quantities | 22,950 |
| Negative quantity percentage | 2.15% |
| Cancelled records with negative quantities | 19493 |
| Cancelled records with positive quantities | 1 |
| Cancelled records with zero quantities | 0 |
| Non-cancelled records with negative quantities | 3457 |

The cancellation record percentage represents the
proportion of transaction records associated with
cancellation invoice identifiers relative to the
total number of transaction records.

It should not be interpreted as the percentage of
customer orders that were cancelled.

### 7.2 Interpretation

The assessment identified 19,494 cancelled transaction
records associated with 8,293 unique cancelled invoices.

Cancelled transaction records represent approximately
1.83% of the original dataset.

Additionally, 22,950 transaction records contain
negative quantities, representing approximately
2.15% of all observations.

The number of records containing negative quantities
exceeds the number of cancelled transaction records.

This indicates that negative quantities are not
exclusively associated with cancellation identifiers.

Negative quantities may represent several types of
business events, including:

- Product returns.
- Order cancellations.
- Inventory adjustments.
- Damaged or missing products.
- Administrative corrections.
- Potential data entry errors.

The presence of cancelled transactions and negative
quantities does not necessarily indicate poor data
quality, as these observations may represent legitimate
retail operations.

However, appropriate transaction classification is
necessary to prevent misleading interpretations of
customer purchasing behaviour and financial performance.

Further investigation is required to determine the
relationship between cancellation identifiers,
negative quantities and other transaction
characteristics.

### 7.3 Business and Analytical Impact

Cancelled transactions and returns may influence
several of the primary analytical objectives of
the Segmenta project.

| Analytical Task | Potential Impact | Suggested Treatment |
|---|---|---|
| Gross revenue | Returns and cancellations may distort gross sales calculations. | Calculate gross sales using eligible positive sales transactions. |
| Net revenue | Excluding valid returns may overestimate realized revenue. | Include relevant signed sales and return values. |
| Customer spending | Cancelled purchases may overestimate actual customer spending. | Calculate gross and net customer monetary values separately. |
| Purchase frequency | Counting cancellation invoices as purchases may inflate purchase frequency. | Count distinct eligible purchase invoices. |
| Customer recency | Cancellation dates may incorrectly represent recent purchasing activity. | Calculate recency using valid purchase transactions. |
| Customer segmentation | Returns may distort customer behavioural and monetary features. | Develop separate purchasing and return-related features. |
| Customer churn prediction | Cancellation activity may incorrectly indicate continued purchasing activity. | Distinguish purchases from returns and cancellations. |
| Customer lifetime value | Ignoring returns may overestimate future customer value. | Account for relevant returns in monetary estimates. |
| Return behaviour | Excluding returns removes potentially valuable behavioural information. | Preserve and analyse return-related transactions separately. |
| Revenue forecasting | Returns and adjustments may influence historical revenue patterns. | Define consistent gross and net revenue measures. |
| Product performance | Returns may distort estimates of product demand. | Distinguish gross quantities sold from returned quantities. |

#### Gross Sales Value

Gross sales value represents the total monetary value
of eligible sales transactions before deductions for
returns and cancellations.

#### Net Transaction Value

Net transaction value represents the signed monetary
contribution of eligible sales, returns and other
relevant transaction adjustments.

Both measures will be maintained separately to provide
a more comprehensive understanding of business
performance.

### 7.4 Proposed Treatment

Cancelled transactions and negative quantities will
be investigated and classified according to their
business context.

A universal removal strategy will not be applied.

| Transaction Category | Proposed Treatment |
|---|---|
| Standard purchase transactions | Retain for purchasing and revenue analysis. |
| Cancelled transactions | Preserve and classify separately. |
| Confirmed product returns | Retain for net revenue and return behaviour analysis. |
| Negative quantities without cancellation identifiers | Investigate and classify according to business context. |
| Cancelled transactions with positive quantities | Investigate potential inconsistencies. |
| Administrative adjustments | Separate from standard merchandise transactions where appropriate. |
| Confirmed erroneous observations | Correct where possible or exclude from relevant analytical datasets. |
| Unresolved transactions | Flag for further investigation. |

#### Transaction Classification

Additional features may be introduced during
preprocessing to distinguish transaction categories.

Proposed features include:

- is_cancelled
- is_negative_quantity
- is_return
- is_purchase
- is_administrative_adjustment
- transaction_type
- transaction_value

Cancellation and negative quantity indicators will
initially be derived from observable transaction
attributes.

Return and administrative classifications will be
assigned only where sufficient supporting evidence
is available.

#### Task-Specific Treatment

For customer segmentation and RFM analysis:

- Calculate recency using valid purchase dates.
- Calculate frequency using distinct purchase invoices.
- Calculate gross and net monetary values separately.
- Develop additional return-related customer features.

For customer churn prediction:

- Define customer inactivity using valid purchasing
  activity.
- Avoid treating cancellations and returns as new
  purchases.
- Investigate whether return behaviour provides
  predictive information.

For customer lifetime value estimation:

- Account for relevant returns and cancellations.
- Distinguish gross spending from net customer value.
- Avoid overstating customer monetary contributions.

For revenue and product analysis:

- Maintain separate gross and net sales measures.
- Analyse returned quantities separately.
- Distinguish merchandise sales from administrative
  and financial adjustments.

All original transaction records will be preserved
within the raw data layer.

### 7.5 Justification

Automatically removing cancelled transactions and
negative quantities may result in the loss of valuable
business information.

Returns and cancellations represent important aspects
of retail operations and may provide insights into:

- Customer satisfaction.
- Purchasing behaviour.
- Product quality.
- Customer retention.
- Financial performance.
- Product return patterns.

However, these observations must be interpreted
carefully, as the underlying reasons for returns
and cancellations are not explicitly recorded.

Treating cancelled transactions as standard purchases
may distort customer purchasing frequency, recency,
monetary values and revenue calculations.

Conversely, excluding all returns and cancellations
may overestimate net revenue and customer lifetime
value while removing potentially useful behavioural
information.

The proposed approach therefore prioritizes:

1. Preservation of legitimate business transactions.
2. Accurate financial calculations.
3. Appropriate transaction classification.
4. Reliable customer behavioural features.
5. Task-specific preprocessing.
6. Mitigation of potential analytical bias.
7. Reproducibility and transparency.

The effectiveness of the selected treatment strategy
will be evaluated through post-preprocessing validation
and comparisons of gross revenue, net revenue,
customer spending and transaction distributions.

All implemented decisions will be documented in the
Data Cleaning Decision Log.


## 8. Numerical Validity Assessment

### 8.1 Unusual Numerical Values

| Data Quality Issue | Record Count | Percentage |
|---|---:|---:|
| Negative quantities | 22950 | est 00.02% |
| Zero quantities | 0 | 00.00% |
| Negative unit prices | 5 | est 00.00% |
| Zero unit prices | 6202 | est 00.01% |

### 8.2 Interpretation

There are few unusual numerical values within the dataset. The largest amount of these are negative quantities, which still amount to less than 0.02% of the total records.

Unusual numerical values may represent legitimate business
events, such as returns, discounts, free products or
administrative adjustments.

### 8.3 Proposed Treatment

The unusual values are to be ignored, as they are represent such a small quantity of the data, and does not represent any significant loss of data.

### 8.4 Justification

We do not know the original values of quantities. It is possible to figure these out through looking at similar items, the price, and the number of items, but this will take a long time. We therefore ignore them for now. 

## 9. Descriptive Statistics

### 9.1 Quantity

| Statistic | Value |
|---|---:|
| Minimum | -80995 |
| Maximum | 80995 |
| Mean | 9.94 |
| Median | 3 |
| Standard deviation | 172.71 |
| First quartile (Q1) | 1 |
| Third quartile (Q3) | 10 |
| Interquartile range (IQR) | 9 |

### 9.2 Unit Price

| Statistic | Value |
|---|---:|
| Minimum | -53594.36 |
| Maximum | 38970 |
| Mean | 4.64 |
| Median | 2.1 |
| Standard deviation | 123.55 |
| First quartile (Q1) | 1.25 |
| Third quartile (Q3) | 4.15 |
| Interquartile range (IQR) | 2.9 |

### 9.3 Interpretation

There are clearly some anomalities and outliers in the numbers, as it is not reasonable to have negative numbers for quantity or unity price. 

The standard deviation for both are very high. Possible explanations for this includes extreme outliers, large wholesale purchases, cancelled transactions or returns, highly skewed distributions, administrative or financial adjustments, and potential data errors.

## 10. Outlier Analysis

The observed extreme minimum and maximum values suggest the potential presence of outliers, cancelled transactions, wholesale purchases and administrative adjustments.

Since standard deviation is sensitive to extreme observations, additional robust statistical measures, including the median, quartiles and interquartile range (IQR), will be examined to better understand the underlying distributions.

Further investigation is required to distinguish legitimate business transactions from potential data quality issues before implementing preprocessing rules.

### 10.1 Methodology

Potential outliers will be investigated using:

- Interquartile Range (IQR)
- Box plots
- Distribution analysis
- Percentile analysis
- Business context

### 10.2 Results


| Feature | Lower Bound | Upper Bound | Lower Outliers | Upper Outliers | Total Outliers | Outliers (%) |
|---|---:|---:|---:|---:|---:|---:|
| quantity | -12.50 | 23.50 | 4459 | 112030 | 116489 | 10.91 |
| unit_price | -17.18 | 38.63 | 5209 | 85713 | 90922 | 8.52 |
| transaction_value | -3.10 | 8.50 | 5 | 68100 | 68105 | 6.38 |

### 10.3 Visualizations

### 10.3 Visualizations

#### Figure 10.1 — Quantity Distribution

![Quantity Distribution](image-1.png)

#### Figure 10.2 — Unit Price Distribution

![Unit Price Distribution](image-2.png)

#### Figure 10.3 — Quantity Boxplot

![Quantity Boxplot](image-3.png)

#### Figure 10.4 — Unit Price Boxplot

![Unit Price Boxplot](image-4.png)

#### Figure 10.5 — Transaction Value Boxplot

![Transaction Value Boxplot](image-5.png)

#### Figure 10.6 — Zoomed Quantity Distribution

![Zoomed Quantity Distribution](image-6.png)

#### Figure 10.7 — Zoomed Unit Price Distribution

![Zoomed Unit Price Distribution](image-7.png)

#### Figure 10.8 — Zoomed Transaction Value Distribution

![Zoomed Transaction Value Distribution](image-8.png)

#### Figure 10.9 — Additional Visualization

![Additional Visualization](image-9.png)

**Note:** The percentile restrictions are applied exclusively
for visualization purposes. No observations have been removed
or modified in the original dataset.

### 10.4 Interpretation

The descriptive statistics indicate substantial variability
in transaction quantities and unit prices, suggesting the
presence of extreme observations within the dataset.

Transaction quantities range from -80,995 to 80,995 units,
while unit prices range from -£53,594.36 to £38,970.00.

The presence of extreme positive and negative values may
be attributed to several factors, including:

- Large wholesale purchases.
- High-value customer transactions.
- Product returns and cancellations.
- Financial and administrative adjustments.
- Potential data entry errors.
- Exceptional purchasing behaviour.

The Interquartile Range (IQR) method provides a robust
approach to identifying observations that deviate from
the central distribution.

However, exceeding the calculated IQR boundaries does
not necessarily indicate that an observation is invalid.

Retail transaction data may naturally contain asymmetric
distributions due to differences in customer purchasing
behaviour, product characteristics and order sizes.

The identified potential outliers may influence:

- Descriptive statistics.
- Revenue calculations.
- Customer segmentation.
- Customer lifetime value estimation.
- Predictive model performance.
- Product demand analysis.
- Revenue forecasting.

Consequently, statistical outlier detection should be
combined with business context to determine whether
individual observations represent legitimate transactions
or potential data quality issues.

### 10.5 Proposed Treatment

Potential outliers will be investigated individually
or by transaction category before preprocessing
decisions are implemented.

| Outlier Category | Proposed Treatment |
|---|---|
| Legitimate wholesale purchases | Retain |
| High-value customer transactions | Retain |
| Unusually large purchase quantities | Investigate and retain if valid |
| Unusually high unit prices | Investigate product and transaction context |
| Cancelled transactions | Classify separately |
| Product returns | Retain for relevant analytical tasks |
| Administrative adjustments | Identify and classify separately |
| Confirmed data entry errors | Correct where possible or exclude |
| Unexplained extreme observations | Flag for further investigation |
| Extreme values affecting model performance | Evaluate feature transformations and robust preprocessing techniques |

The following preprocessing techniques may be considered
during subsequent analytical stages:

- Robust scaling.
- Logarithmic transformations for appropriate non-negative features.
- Yeo-Johnson transformations for signed numerical features.
- Winsorization.
- Percentile-based capping.
- Task-specific filtering.
- Outlier indicator features.
- Sensitivity analysis.

The selection of preprocessing techniques will depend
on the characteristics of each feature and the
requirements of the downstream analytical task.

Original transaction values will be preserved within
the raw data layer to ensure reproducibility,
traceability and data integrity.

### 10.6 Justification

Extreme values should not automatically be removed,
as they may represent legitimate wholesale purchases
or high-value customers.

Automatically excluding statistical outliers may
introduce selection bias and result in the loss of
valuable business information.

In particular, removing legitimate extreme observations
could lead to:

- Underestimation of total revenue.
- Underrepresentation of high-value customers.
- Distorted customer purchasing behaviour.
- Inaccurate customer lifetime value estimates.
- Reduced representativeness of customer segments.
- Underestimation of product demand.
- Loss of meaningful business events.

Conversely, retaining all extreme observations without
appropriate investigation may negatively influence
statistical analysis and predictive model performance.

Distance-based machine learning algorithms, such as
K-means clustering, are particularly sensitive to
extreme feature values because these observations may
disproportionately influence cluster centroids and
distance calculations.

Therefore, the proposed approach prioritizes:

1. Data preservation.
2. Statistical investigation.
3. Business context.
4. Task-specific preprocessing.
5. Model robustness.
6. Reproducibility and transparency.

Rather than applying a universal outlier removal rule,
different treatment strategies will be evaluated
according to their analytical objectives.

The effectiveness of the selected strategies will be
assessed through post-preprocessing validation,
sensitivity analysis and model performance evaluation.

All implemented outlier treatment decisions will be
documented in the Data Cleaning Decision Log.

## 11. Data Consistency Assessment

### 11.1 Consistency Checks

| Validation Check | Result | Status |
|---|---|---|
| Invoice identifier format | 6 | Warning |
| Product identifier format | 63 | Warning |
| Customer identifier format | 0 | Passed |
| Transaction date validity | 1 | Warning |
| Country naming consistency | 43 | Under Investigation |
| Product description consistency | affected products: 1212; affected records: 419803 | Warning |
| Invoice-to-customer consistency | 0 | Passed |
| Cancellation and quantity consistency | 1 | Warning |

### 11.2 Interpretation

The consistency assessment indicates that the dataset generally demonstrates satisfactory structural and relational consistency, although several areas require further investigation.

A limited number of invoice and product identifiers deviate from the expected formats. These deviations may represent legitimate administrative, financial or non-merchandise transactions rather than data entry errors.

No format violations were identified among non-null customer identifiers. Furthermore, no invoices were associated with multiple distinct non-null customer identifiers, supporting the reliability of customer-level transaction attribution.

The most prominent consistency concern relates to product descriptions. A total of 1,212 product identifiers are associated with multiple descriptions, affecting 419,803 transaction records. These variations may result from spelling differences, product renaming, inconsistent data entry or administrative adjustments.

Although description inconsistencies may affect product-level interpretation and reporting, their impact on customer segmentation and predictive modelling may be limited when product identifiers are used as the primary reference.

Potential exceptions were also identified in transaction date validity and cancellation-to-quantity consistency. These require individual investigation before appropriate preprocessing decisions can be established.

Overall, the dataset demonstrates sufficient consistency to support further analysis, provided that the identified exceptions are investigated and addressed through appropriate preprocessing strategies.

### 11.3 Proposed Treatment

| Validation Check | Proposed Treatment | Justification |
|---|---|---|
| Invoice identifier format | Investigate and categorize non-standard invoice identifiers. | Preserve legitimate administrative and financial transactions. |
| Product identifier format | Classify standard merchandise and special transaction codes separately. | Prevent non-merchandise transactions from distorting product analysis. |
| Customer identifier format | Retain existing valid identifiers. | No format inconsistencies were identified among non-null identifiers. |
| Transaction date validity | Investigate the exceptional transaction and flag or exclude it if confirmed invalid. | Ensure reliable chronological analysis and forecasting. |
| Country naming consistency | Investigate naming variations and standardize confirmed inconsistencies. | Improve geographic aggregation and comparability. |
| Product description consistency | Normalize descriptions and establish representative descriptions for product identifiers where appropriate. | Improve product-level consistency and interpretability. |
| Invoice-to-customer consistency | Retain existing customer-to-invoice relationships. | No conflicting non-null customer identifiers were identified. |
| Cancellation and quantity consistency | Investigate the exceptional transaction and classify it according to its business context. | Prevent incorrect treatment of returns and administrative adjustments. |

The proposed treatments prioritize data preservation and correction over unnecessary record exclusion.

Where inconsistencies cannot be reliably resolved, affected observations will be flagged rather than arbitrarily modified or removed.

All preprocessing decisions will be documented in the Data Cleaning Decision Log and evaluated through post-preprocessing validation.

## 12. Data Quality Issue Register

| ID | Issue | Affected Records | Severity | Status |
|---|---|---:|---|---|
| DQ-001 | Missing customer IDs | 243007 | High | Open |
| DQ-002 | Missing descriptions | 4382 | Low | Open |
| DQ-003 | Potential duplicate records | 34335 | High | Open |
| DQ-004 | Cancelled transactions | 19494 | Medium | Open |
| DQ-005 | Negative quantities | 22950 | Medium | Open |
| DQ-006 | Zero quantities | 0 | Low | Open |
| DQ-007 | Negative prices | 5 | Low | Open |
| DQ-008 | Zero prices | 6202 | TBD | Open |
| DQ-009 | Potential numerical outliers | 183909 | High | Open |
| DQ-010 | Data inconsistencies | 0 | Low | Open |

### Severity Classification

Data quality issues are classified according to their
potential impact on data reliability, business insights,
statistical analysis and predictive model performance.

| Severity | Definition |
|---|---|
| Critical | Compromises data integrity and prevents reliable analysis or modelling. Requires immediate resolution. |
| High | Significantly affects analytical results, introduces bias or reduces model reliability. Requires treatment before modelling. |
| Medium | Affects specific analytical tasks but does not compromise the overall usability of the dataset. Requires investigation and appropriate treatment. |
| Low | Has limited impact on analytical results and does not materially affect model performance or business insights. |

Severity is assigned based on the following criteria:

- Proportion of affected records.
- Importance of the affected feature.
- Impact on statistical reliability.
- Potential introduction of bias.
- Impact on downstream machine learning models.
- Impact on business insights and decision-making.
- Possibility of recovering or correcting affected records.

Severity is evaluated in relation to the intended
analytical tasks rather than solely on the number of
affected records.

For example, missing customer identifiers may have a
significant impact on customer segmentation and churn
prediction, while having a limited impact on aggregate
revenue analysis.

Furthermore, unusual observations are not automatically
classified as data quality errors, as they may represent
legitimate business behaviour.

## 13. Data Cleaning Decision Log

All preprocessing decisions must be documented to ensure
transparency, reproducibility and methodological consistency.

| Decision ID | Issue | Selected Treatment | Justification |
|---|---|---|---|
| DC-001 | Missing customer IDs | remove | time constraint |
| DC-002 | Missing descriptions | remove | time constraint |
| DC-003 | Duplicate records | remove | time constraint |
| DC-004 | Cancelled transactions | remove | time constraint |
| DC-005 | Negative quantities | remove | time constraint |
| DC-006 | Zero quantities | remove | time constraint |
| DC-007 | Negative prices | remove | time constraint |
| DC-008 | Zero prices | remove | time constraint |
| DC-009 | Outliers | remove | time constraint |
| DC-010 | Inconsistent values | remove | time constraint |

## 14. Suitability for Downstream Analysis

Different analytical tasks require different preprocessing
strategies, depending on their data requirements,
methodological assumptions and business objectives.

### 14.1 Suitability Classification

| Suitability | Definition |
|---|---|
| Highly suitable | Meets essential analytical requirements with minimal preprocessing. |
| Suitable | Meets most requirements but requires standard preprocessing. |
| Conditionally suitable | Requires significant preprocessing or additional methodological assumptions. |
| Unsuitable | Does not meet essential analytical requirements. |

### 14.2 Analytical Suitability Assessment

| Analytical Task | Data Requirements | Suitability |
|---|---|---|
| Revenue analysis | Valid dates, quantities and prices | Suitable |
| Customer segmentation | Identifiable customers and purchase history | Conditionally suitable |
| Churn prediction | Customer IDs and chronological purchase history | Conditionally suitable |
| Customer lifetime value | Customer IDs, frequency and spending | Conditionally suitable |
| Revenue forecasting | Reliable chronological revenue data | Suitable |
| Product analysis | Product identifiers and transaction history | Highly suitable |

### 14.3 Interpretation

The dataset demonstrates sufficient potential to support
the intended analytical objectives of Segmenta. However,
its suitability varies depending on the specific data
requirements of each analytical task.

Customer-level analysis is particularly affected by
missing customer identifiers, which may reduce the
representativeness of the analytical population and
introduce selection bias.

Revenue-related analysis requires careful treatment of
cancelled transactions, returns, negative prices and
extreme monetary values to ensure reliable financial
estimates.

Churn prediction requires an operational definition of
customer churn, as the dataset does not explicitly
record whether a customer has terminated their
relationship with the retailer.

Furthermore, the limited historical observation period
may restrict the reliability of long-term revenue
forecasts and customer lifetime value estimates.

### 14.4 Potential Sources of Bias

- Missing customer identifiers
- Customer selection bias
- Geographic concentration
- Seasonal purchasing patterns
- Limited historical observation period
- Extreme purchasing behaviour
- Preprocessing and exclusion decisions
- Temporal bias

### 14.5 Mitigation Strategies

- Develop task-specific preprocessing strategies.
- Preserve the original transaction dataset.
- Quantify the impact of excluding incomplete records.
- Investigate extreme observations before removal.
- Distinguish legitimate returns from invalid transactions.
- Define customer churn using a consistent inactivity threshold.
- Use chronological training and testing splits.
- Prevent data leakage during feature engineering.
- Evaluate model sensitivity to preprocessing decisions.
- Document all methodological assumptions and limitations.

### 14.6 Overall Assessment

The dataset is considered conditionally suitable for
the overall objectives of Segmenta, provided that
the identified data quality issues are appropriately
addressed through a reproducible preprocessing pipeline.

The suitability assessment will be revisited following
data preprocessing and post-cleaning validation.

### Potential Sources of Bias

- Missing customer identifiers
- Historical purchasing behaviour
- Geographic concentration
- Customer selection bias
- Seasonal purchasing patterns
- Limited observation period
- Preprocessing and exclusion decisions

### Mitigation Strategies

To minimize the impact of potential sources of bias,
the following mitigation strategies are proposed:

| Source of Bias | Mitigation Strategy |
|---|---|
| Missing customer identifiers | Exclude unidentified customers from customer-level modelling while retaining eligible transactions for aggregate revenue and product analysis. Compare identified and unidentified transactions to assess potential selection bias. |
| Historical purchasing behaviour | Interpret findings within the historical context of the dataset and avoid assuming that historical purchasing patterns represent current consumer behaviour. |
| Geographic concentration | Analyse the geographic distribution of transactions and customers. Evaluate whether dominant markets disproportionately influence analytical results. |
| Customer selection bias | Compare the characteristics of included and excluded observations to assess the representativeness of the analytical population. |
| Seasonal purchasing patterns | Incorporate temporal features and investigate seasonal trends. Use chronological data splits when developing predictive models. |
| Limited observation period | Define realistic prediction horizons and acknowledge limitations associated with long-term forecasting, churn prediction and customer lifetime value estimation. |
| Preprocessing and exclusion decisions | Preserve the original dataset, document all preprocessing decisions and compare data distributions before and after cleaning. |

Additional methodological strategies include:

- Use chronological training, validation and testing splits
  to prevent temporal data leakage.
- Investigate extreme observations before removing them.
- Distinguish legitimate business events from data quality errors.
- Develop task-specific preprocessing strategies to minimize
  unnecessary information loss.
- Perform sensitivity analysis to evaluate the impact of
  alternative preprocessing decisions.
- Evaluate model performance across relevant customer segments
  and geographic markets where sufficient data is available.
- Ensure reproducibility through documented SQL queries,
  Python scripts and version control.

Although these strategies cannot completely eliminate bias,
they aim to reduce its impact and improve the reliability,
transparency and interpretability of analytical results.

The effectiveness of these strategies will be evaluated
during preprocessing, exploratory data analysis and model
validation.

## 15. Preprocessing Plan

Based on the findings of this assessment, a reproducible
preprocessing pipeline will be developed.

- [ ] Define data cleaning rules
- [ ] Handle missing values
- [ ] Investigate duplicate records
- [ ] Classify cancellations and returns
- [ ] Validate numerical values
- [ ] Standardize categorical variables
- [ ] Investigate and handle outliers
- [ ] Validate cleaned data
- [ ] Create analytical datasets
- [ ] Document preprocessing decisions
- [ ] Implement automated data quality tests

## 16. Post-Preprocessing Validation

This section evaluates the effectiveness of the preprocessing
pipeline by comparing relevant data quality and business
metrics before and after cleaning.

The objective is to ensure that preprocessing improves
data quality without introducing unnecessary information
loss or unintended analytical bias.

### 16.1 Validation Metrics

| Metric | Before Cleaning | After Cleaning | Change |
|---|---:|---:|---:|
| Total records | 1,067,371 | TBD | TBD |
| Unique customers | TBD | TBD | TBD |
| Unique invoices | TBD | TBD | TBD |
| Missing customer IDs | 243,007 | TBD | TBD |
| Missing descriptions | 4,382 | TBD | TBD |
| Excess duplicate records | 34,335 | TBD | TBD |
| Cancelled transactions | TBD | TBD | TBD |
| Negative quantities | TBD | TBD | TBD |
| Zero quantities | TBD | TBD | TBD |
| Negative prices | TBD | TBD | TBD |
| Zero prices | TBD | TBD | TBD |
| Potential numerical outliers | TBD | TBD | TBD |
| Gross sales value (£) | TBD | TBD | TBD |
| Net transaction value (£) | TBD | TBD | TBD |

### 16.2 Records Retained

TBD — To be calculated after preprocessing.

### 16.3 Records Excluded

TBD — To be calculated after preprocessing.

Excluded records will be documented according to their
respective exclusion reasons.

| Exclusion Reason | Records Excluded |
|---|---:|
| Erroneous duplicate records | TBD |
| Confirmed invalid quantities | TBD |
| Confirmed invalid prices | TBD |
| Invalid transaction dates | TBD |
| Unresolved data inconsistencies | TBD |
| Other exclusions | TBD |
| Total unique records excluded | TBD |

### 16.4 Percentage of Data Retained

TBD — To be calculated after preprocessing.

Data retention will be calculated as:

$$
\text{Data Retention Rate} =
\frac{\text{Retained Original Records}}
{\text{Original Records}} \times 100
$$

Retention rates will also be calculated separately
for task-specific analytical datasets.

### 16.5 Impact of Preprocessing

The impact of preprocessing will be evaluated across
the following dimensions:

- Data completeness.
- Data uniqueness.
- Data validity.
- Data consistency.
- Information preservation.
- Customer population coverage.
- Revenue preservation.
- Statistical distribution changes.
- Potential selection bias.
- Analytical suitability.

### 16.6 Validation Criteria

The preprocessing pipeline will be considered successful
when the following criteria have been evaluated:

- [ ] Original raw data remains unchanged.
- [ ] All preprocessing decisions are documented.
- [ ] Confirmed erroneous duplicates are addressed.
- [ ] Missing values are treated according to analytical objectives.
- [ ] Invalid observations are corrected, flagged or excluded.
- [ ] Legitimate returns and cancellations are appropriately classified.
- [ ] Legitimate extreme observations are preserved.
- [ ] Changes in revenue and transaction values are explainable.
- [ ] Record exclusions are traceable.
- [ ] Customer-level datasets contain valid customer identifiers.
- [ ] Task-specific analytical datasets are validated.
- [ ] The preprocessing pipeline is reproducible.

The final validation results will be documented after
the preprocessing pipeline has been implemented.

## 17. Limitations

Although the Online Retail II dataset provides a valuable
foundation for customer intelligence and predictive
analytics, several limitations must be considered when
interpreting the analytical results.

### 17.1 Dataset Limitations

- The dataset represents a single online retailer,
  limiting the generalizability of findings to other
  retailers and industries.

- The data is historical and may not reflect current
  consumer behaviour, market conditions or purchasing
  preferences.

- The observation period is limited, restricting the
  analysis of long-term customer behaviour and lifetime
  value.

- Transaction records do not capture all factors
  influencing customer purchasing decisions.

- Customer demographic information is unavailable,
  limiting the scope of customer profiling.

- Geographic concentration may reduce the
  representativeness of findings across international
  markets.

- Product acquisition costs and operational expenses
  are unavailable, preventing reliable profit-based
  analysis.

### 17.2 Data Quality Limitations

- A total of 243,007 transaction records (22.76%)
  contain missing customer identifiers, potentially
  introducing selection bias in customer-level analysis.

- A total of 4,382 transaction records (0.41%)
  contain missing product descriptions.

- The dataset contains 34,335 potential excess
  duplicate records, representing 3.22% of all
  transaction records.

- The absence of a unique transaction-line identifier
  limits the ability to conclusively distinguish
  erroneous duplicates from legitimate repeated
  transaction lines.

- A total of 1,212 product identifiers are associated
  with multiple descriptions, affecting 419,803
  transaction records.

- Extreme numerical observations cannot always be
  independently verified.

- The business context of certain administrative
  transactions, adjustments and non-standard
  identifiers is not explicitly documented.

- The underlying causes of missing values and other
  data quality issues cannot be conclusively established.

### 17.3 Analytical and Modelling Limitations

- Customer churn is not explicitly recorded and must
  be operationally defined using purchasing inactivity.

- Different churn definitions may produce different
  customer classifications and predictive results.

- Customers may have purchasing histories outside
  the available observation period.

- Customers near the end of the observation period
  may have insufficient follow-up time for reliable
  churn classification.

- Customer lifetime value estimates depend on
  assumptions regarding future purchasing behaviour.

- Revenue-based customer lifetime value estimates
  should not be interpreted as customer profitability.

- Historical purchasing patterns may not remain
  consistent over time.

- Preprocessing decisions, feature engineering and
  model selection may influence downstream analytical
  results.

- Predictive relationships should not automatically
  be interpreted as causal relationships.

### 17.4 Methodological Limitations

The data quality assessment relies on statistical
validation, structural consistency checks and inferred
business rules.

The original operational systems and supporting business
documentation are unavailable for independent verification.

Consequently, some observations can only be classified
as potential data quality issues rather than confirmed
errors.

These limitations will be considered throughout
preprocessing, exploratory data analysis, feature
engineering, predictive modelling and interpretation
of the final results.

## 18. Conclusion

TBD

The conclusion will summarize the most significant data
quality findings, justify the selected preprocessing
strategies and evaluate whether the dataset is suitable
for the intended analytical and predictive modelling tasks.

## 19. Next Steps

### Phase 1 — Data Acquisition and Understanding

- [x] Define project objectives
- [x] Acquire dataset
- [x] Configure PostgreSQL database
- [x] Implement data ingestion pipeline
- [x] Import raw transaction records
- [x] Investigate missing values
- [x] Investigate potential duplicate records
- [x] Assess numerical validity
- [x] Investigate data consistency
- [ ] Finalize outlier analysis
- [ ] Finalize data quality issue register
- [ ] Finalize data cleaning decision log
- [ ] Finalize data quality assessment report

### Phase 2 — Data Preprocessing

- [ ] Design preprocessing pipeline
- [ ] Implement missing value treatment
- [ ] Implement duplicate treatment
- [ ] Standardize categorical variables
- [ ] Investigate special transaction codes
- [ ] Classify returns and cancellations
- [ ] Address confirmed invalid observations
- [ ] Implement data quality indicators
- [ ] Create validated transaction dataset
- [ ] Create task-specific analytical datasets
- [ ] Conduct post-preprocessing validation
- [ ] Document preprocessing results

### Phase 3 — Exploratory Data Analysis

- [ ] Analyse revenue distributions
- [ ] Analyse purchasing behaviour
- [ ] Analyse customer characteristics
- [ ] Analyse product performance
- [ ] Analyse geographic distributions
- [ ] Investigate seasonality
- [ ] Investigate customer retention
- [ ] Develop business insights
- [ ] Document exploratory findings

### Phase 4 — Feature Engineering

- [ ] Define customer-level aggregation rules
- [ ] Develop RFM features
- [ ] Develop customer behavioural features
- [ ] Develop temporal features
- [ ] Develop return and cancellation features
- [ ] Define churn prediction target
- [ ] Define prediction and observation windows
- [ ] Prevent temporal data leakage
- [ ] Validate engineered features

### Phase 5 — Customer Segmentation

- [ ] Implement RFM analysis
- [ ] Evaluate feature transformations
- [ ] Implement feature scaling
- [ ] Develop clustering models
- [ ] Evaluate clustering performance
- [ ] Interpret customer segments
- [ ] Develop segment profiles
- [ ] Generate business recommendations

### Phase 6 — Predictive Analytics

- [ ] Establish baseline models
- [ ] Develop customer churn prediction models
- [ ] Develop customer lifetime value models
- [ ] Develop revenue forecasting models
- [ ] Perform temporal model validation
- [ ] Evaluate model performance
- [ ] Conduct model explainability analysis
- [ ] Perform sensitivity analysis
- [ ] Document modelling results

### Phase 7 — Business Intelligence and Deployment

- [ ] Design analytical dashboard
- [ ] Implement customer segmentation visualizations
- [ ] Implement customer churn risk visualizations
- [ ] Implement customer lifetime value visualizations
- [ ] Implement revenue forecasting visualizations
- [ ] Develop actionable business recommendations
- [ ] Implement dashboard application
- [ ] Finalize project documentation
- [ ] Publish portfolio project

## 20. References

### Dataset

- Chen, D. (2012). Online Retail II [Dataset].
  UCI Machine Learning Repository.
  https://doi.org/10.24432/C5CG6D

### Statistical Methods

- Tukey, J. W. (1977).
  Exploratory Data Analysis.
  Addison-Wesley.

- Little, R. J. A., & Rubin, D. B. (2019).
  Statistical Analysis with Missing Data (3rd ed.).
  Wiley.

- NIST/SEMATECH.
  e-Handbook of Statistical Methods.
  https://www.itl.nist.gov/div898/handbook/

### Methodological Framework

- Chapman, P., Clinton, J., Kerber, R., Khabaza, T.,
  Reinartz, T., Shearer, C., & Wirth, R. (2000).
  CRISP-DM 1.0: Step-by-Step Data Mining Guide.

### Technical Documentation

- PostgreSQL Documentation.
  https://www.postgresql.org/docs/

- pandas Documentation.
  https://pandas.pydata.org/docs/

- NumPy Documentation.
  https://numpy.org/doc/

- Matplotlib Documentation.
  https://matplotlib.org/stable/

- Seaborn Documentation.
  https://seaborn.pydata.org/

- SQLAlchemy Documentation.
  https://docs.sqlalchemy.org/

- Scikit-learn Documentation.
  https://scikit-learn.org/stable/