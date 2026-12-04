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

- TBD
- TBD
- TBD

### Overall Data Quality Assessment

TBD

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

### 5.1 Results

| Feature | Missing Count | Missing Percentage |
|---|---:|---:|
| invoice_id | 0 | 00.00% |
| stock_code | 0 | 00.00% |
| description | 4382 | 00.41% |
| quantity | 0 | 00.00% |
| invoice_date | 0 | 00.00% |
| unit_price | 0 | 00.00% |
| customer_id | 243007 | 22.76% |
| country | 0 | 00.00% |

### 5.2 Visualization

![alt text](image.png)

### 5.3 Interpretation

There are many missing values in the customer_id column, and a few in the description column. There are no other missing values.

### 5.4 Business and Analytical Impact

TBD

Consider how missing values may affect:

- Customer segmentation
- Customer churn prediction
- Customer lifetime value estimation
- Revenue analysis
- Product performance analysis

### 5.5 Proposed Treatment

TBD

### 5.6 Justification

TBD

## 6. Duplicate Record Analysis

### 6.1 Results

| Metric | Result |
|---|---:|
| Total records | TBD |
| Duplicate groups | TBD |
| Excess duplicate records | TBD |
| Duplicate percentage | TBD |

Excess duplicate records are defined as the number of
identical rows beyond the first occurrence in each group.

### 6.2 Interpretation

TBD

Identical transaction records do not necessarily represent
erroneous duplicates. Their business context must be
investigated before removal.

### 6.3 Proposed Treatment

TBD

### 6.4 Justification

TBD

## 7. Cancelled Transactions and Returns

There are both cancelled records as well as invoices present in the dataset.

### 7.1 Results

| Metric | Result |
|---|---:|
| Cancelled transaction records | 19494 |
| Unique cancelled invoices | 8293 |
| Cancellation record percentage | est 00.02% |
| Records with negative quantities | 22950 |
| Cancelled records with negative quantities | TBD |

### 7.2 Interpretation

TBD

### 7.3 Business and Analytical Impact

TBD

Consider the impact on:

- Gross revenue
- Net revenue
- Customer spending
- Purchase frequency
- Customer lifetime value
- Return behaviour

### 7.4 Proposed Treatment

TBD

### 7.5 Justification

TBD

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

| Feature | Lower Bound | Upper Bound | Potential Outliers |
|---|---:|---:|---:|
| quantity | TBD | TBD | TBD |
| unit_price | TBD | TBD | TBD |
| transaction_value | TBD | TBD | TBD |

### 10.3 Visualizations

<!-- Uncomment when the figures have been generated.

![Quantity Distribution](figures/quantity_distribution.png)

![Price Distribution](figures/price_distribution.png)

![Quantity Boxplot](figures/quantity_boxplot.png)

![Price Boxplot](figures/price_boxplot.png)

-->

### 10.4 Interpretation

TBD

### 10.5 Proposed Treatment

TBD

### 10.6 Justification

TBD

Extreme values should not automatically be removed.
They may represent legitimate wholesale purchases or
high-value customers.

## 11. Data Consistency Assessment

### 11.1 Consistency Checks

| Validation Check | Result | Status |
|---|---|---|
| Invoice identifier format | TBD | Pending |
| Product identifier format | TBD | Pending |
| Customer identifier format | TBD | Pending |
| Transaction date validity | TBD | Pending |
| Country naming consistency | TBD | Pending |
| Product description consistency | TBD | Pending |
| Invoice-to-customer consistency | TBD | Pending |
| Cancellation and quantity consistency | TBD | Pending |

### 11.2 Interpretation

TBD

### 11.3 Proposed Treatment

TBD

## 12. Data Quality Issue Register

| ID | Issue | Affected Records | Severity | Status |
|---|---|---:|---|---|
| DQ-001 | Missing customer IDs | TBD | TBD | Open |
| DQ-002 | Missing descriptions | TBD | TBD | Open |
| DQ-003 | Potential duplicate records | TBD | TBD | Open |
| DQ-004 | Cancelled transactions | TBD | TBD | Open |
| DQ-005 | Negative quantities | TBD | TBD | Open |
| DQ-006 | Zero quantities | TBD | TBD | Open |
| DQ-007 | Negative prices | TBD | TBD | Open |
| DQ-008 | Zero prices | TBD | TBD | Open |
| DQ-009 | Potential numerical outliers | TBD | TBD | Open |
| DQ-010 | Data inconsistencies | TBD | TBD | Open |

### Severity Classification

| Severity | Definition |
|---|---|
| Critical | Prevents reliable analysis |
| High | Significantly affects analytical results |
| Medium | May affect specific analytical tasks |
| Low | Limited impact on analytical results |

Severity is assigned according to the observed impact
on the intended analytical tasks.

## 13. Data Cleaning Decision Log

All preprocessing decisions must be documented to ensure
transparency, reproducibility and methodological consistency.

| Decision ID | Issue | Selected Treatment | Justification |
|---|---|---|---|
| DC-001 | Missing customer IDs | TBD | TBD |
| DC-002 | Missing descriptions | TBD | TBD |
| DC-003 | Duplicate records | TBD | TBD |
| DC-004 | Cancelled transactions | TBD | TBD |
| DC-005 | Negative quantities | TBD | TBD |
| DC-006 | Zero quantities | TBD | TBD |
| DC-007 | Negative prices | TBD | TBD |
| DC-008 | Zero prices | TBD | TBD |
| DC-009 | Outliers | TBD | TBD |
| DC-010 | Inconsistent values | TBD | TBD |

## 14. Suitability for Downstream Analysis

Different analytical tasks may require different
preprocessing strategies.

| Analytical Task | Data Requirements | Suitability |
|---|---|---|
| Revenue analysis | Valid dates, quantities and prices | TBD |
| Customer segmentation | Identifiable customers and purchase history | TBD |
| Churn prediction | Customer IDs and chronological purchase history | TBD |
| Customer lifetime value | Customer IDs, frequency and spending | TBD |
| Revenue forecasting | Reliable chronological revenue data | TBD |
| Product analysis | Product identifiers and transaction history | TBD |

### Potential Sources of Bias

- Missing customer identifiers
- Historical purchasing behaviour
- Geographic concentration
- Customer selection bias
- Seasonal purchasing patterns
- Limited observation period
- Preprocessing and exclusion decisions

### Mitigation Strategies

TBD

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

This section will be completed after the preprocessing
pipeline has been implemented.

| Metric | Before Cleaning | After Cleaning | Change |
|---|---:|---:|---:|
| Total records | TBD | TBD | TBD |
| Unique customers | TBD | TBD | TBD |
| Unique invoices | TBD | TBD | TBD |
| Missing customer IDs | TBD | TBD | TBD |
| Duplicate records | TBD | TBD | TBD |
| Gross sales value | TBD | TBD | TBD |
| Net transaction value | TBD | TBD | TBD |

### Records Retained

TBD

### Records Excluded

TBD

### Percentage of Data Retained

TBD

### Impact of Preprocessing

TBD

## 17. Limitations

- The dataset represents a single online retailer.
- The data is historical and may not reflect current
  consumer behaviour.
- Customer churn is not explicitly recorded.
- Missing customer identifiers may introduce selection bias.
- Transaction records do not capture all factors influencing
  customer purchasing decisions.
- Some unusual values cannot be independently verified.
- Data quality decisions may affect downstream model
  performance and interpretation.

Additional limitations identified during the assessment:

- TBD

## 18. Conclusion

TBD

The conclusion will summarize the most significant data
quality findings, justify the selected preprocessing
strategies and evaluate whether the dataset is suitable
for the intended analytical and predictive modelling tasks.

## 19. Next Steps

- [ ] Finalize data quality assessment
- [ ] Implement preprocessing pipeline
- [ ] Validate cleaned data
- [ ] Conduct exploratory data analysis
- [ ] Perform customer feature engineering
- [ ] Implement RFM analysis
- [ ] Develop customer segmentation models
- [ ] Develop predictive machine learning models

## 20. References

- UCI Machine Learning Repository. Online Retail II Dataset.
  https://archive.ics.uci.edu/dataset/502/online+retail+ii

- PostgreSQL Documentation.
  https://www.postgresql.org/docs/

- pandas Documentation.
  https://pandas.pydata.org/docs/

- CRISP-DM: Cross-Industry Standard Process for Data Mining.