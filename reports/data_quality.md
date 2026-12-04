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