# Segmenta

### Customer Intelligence & Predictive Analytics Platform

Segmenta is an end-to-end data science project designed to transform
retail transaction data into actionable business intelligence through
statistical analysis, machine learning and predictive modelling.

The platform aims to help e-commerce businesses understand customer
behaviour, identify valuable customer segments, predict customer
churn, estimate future customer value and support data-driven
business decisions.

## Project Status

🚧 Currently under development.

## Project Objectives

- Analyse customer purchasing behaviour and transaction patterns.
- Identify meaningful customer segments using unsupervised learning.
- Predict customer churn using supervised machine learning.
- Estimate Customer Lifetime Value (CLV).
- Forecast future revenue using time-series analysis.
- Translate analytical insights into actionable business strategies.
- Develop a reproducible and scalable data science pipeline.

## Business Problem

E-commerce businesses generate large volumes of transactional data,
but extracting meaningful insights from this data remains a challenge.

Understanding which customers generate the most value, which customers
are likely to become inactive and how purchasing behaviour changes
over time can help businesses improve customer retention, allocate
resources effectively and support long-term revenue growth.

Segmenta addresses these challenges by combining traditional business
analytics with statistical modelling and machine learning.

## Key Features

### Exploratory Data Analysis

- Data cleaning and preprocessing
- Missing value and outlier analysis
- Revenue and sales analysis
- Customer purchasing behaviour
- Product performance analysis
- Geographic analysis
- Cohort and retention analysis
- Seasonal purchasing patterns

### Customer Segmentation

- Recency, Frequency and Monetary (RFM) analysis
- K-Means clustering
- Feature scaling and transformation
- Principal Component Analysis (PCA)
- Cluster evaluation using silhouette scores
- Customer profiling and interpretation

### Customer Churn Prediction

- Customer inactivity prediction
- Logistic Regression
- Random Forest
- XGBoost
- LightGBM
- Hyperparameter optimization
- Model performance evaluation
- Explainable AI using SHAP

### Customer Lifetime Value (CLV)

- Future customer spending prediction
- Probabilistic customer behaviour modelling
- BG/NBD and Gamma-Gamma models
- Machine learning regression models
- Identification of high-value customers

### Revenue Forecasting

- Historical revenue analysis
- Trend and seasonality decomposition
- Time-series forecasting
- Statistical and machine learning models
- Forecast uncertainty estimation

### Business Intelligence Dashboard

- Interactive data visualizations
- Key performance indicators (KPIs)
- Customer segmentation overview
- Customer churn risk analysis
- Customer lifetime value predictions
- Revenue forecasts
- Data-driven business recommendations

## Dataset

The project uses the Online Retail II dataset from the UCI
Machine Learning Repository.

The dataset contains approximately 1.07 million real-world retail
transaction records from a UK-based online retailer between
December 2009 and December 2011.

[Online Retail II Dataset](https://archive.ics.uci.edu/dataset/502/online+retail+ii)

### Dataset Variables

| Variable | Description |
|---|---|
| Invoice | Unique transaction identifier |
| StockCode | Unique product identifier |
| Description | Product description |
| Quantity | Number of units purchased |
| InvoiceDate | Transaction date and time |
| Price | Unit price in GBP |
| Customer ID | Unique customer identifier |
| Country | Customer's country |

## Technology Stack

| Category | Technologies |
|---|---|
| Programming | Python, SQL |
| Database | PostgreSQL |
| Database Connectivity | SQLAlchemy, psycopg2 |
| Data Processing | pandas, NumPy |
| Statistical Analysis | SciPy, statsmodels |
| Machine Learning | scikit-learn, XGBoost, LightGBM |
| Explainable AI | SHAP |
| Data Visualization | Matplotlib, Seaborn, Plotly |
| Dashboard | Streamlit |
| API Development | FastAPI |
| Experiment Tracking | MLflow |
| Testing | pytest |
| Containerization | Docker |
| Version Control | Git, GitHub |
| Development Environment | VS Code, Jupyter Notebook |

The technology stack includes planned integrations.

## System Architecture

```mermaid
flowchart TD
    A[Online Retail II Dataset] --> B[Data Ingestion]
    B --> C[Data Cleaning and Validation]
    C --> D[PostgreSQL Database]
    D --> E[Exploratory Data Analysis]
    E --> F[Feature Engineering]

    F --> G[Customer Segmentation]
    F --> H[Churn Prediction]
    F --> I[Customer Lifetime Value]
    F --> J[Revenue Forecasting]

    G --> K[Model Evaluation]
    H --> K
    I --> K
    J --> K

    K --> L[Business Intelligence Dashboard]
    L --> M[Business Recommendations]
```

## Methodology

The project follows the CRISP-DM methodology:

1. **Business Understanding**  
   Define business objectives, analytical questions and success
   criteria.

2. **Data Understanding**  
   Explore the dataset, identify patterns and assess data quality.

3. **Data Preparation**  
   Clean, transform and structure the data for statistical analysis
   and machine learning.

4. **Modelling**  
   Develop and compare statistical and machine learning models.

5. **Evaluation**  
   Evaluate model performance, interpret results and assess
   business relevance.

6. **Deployment**  
   Integrate analytical insights and model predictions into an
   interactive business intelligence platform.

## Model Evaluation

Different evaluation metrics will be used depending on the
analytical task.

| Task | Evaluation Metrics |
|---|---|
| Customer Segmentation | Silhouette Score, Davies-Bouldin Index |
| Churn Prediction | Precision, Recall, F1-score, ROC-AUC, PR-AUC |
| Customer Lifetime Value | MAE, RMSE, R² |
| Revenue Forecasting | MAE, RMSE, WAPE |

Baseline models will be used to benchmark predictive performance.

Chronological data splitting and time-series validation will be
applied where appropriate to prevent data leakage and ensure
realistic model evaluation.

## Project Structure

Planned repository structure:

```text
segmenta/
├── data/
│   ├── raw/
│   └── processed/
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_exploratory_analysis.ipynb
│   ├── 03_customer_segmentation.ipynb
│   ├── 04_churn_prediction.ipynb
│   ├── 05_customer_lifetime_value.ipynb
│   └── 06_revenue_forecasting.ipynb
├── src/
│   ├── database.py
│   ├── data_ingestion.py
│   ├── preprocessing.py
│   ├── feature_engineering.py
│   ├── segmentation.py
│   ├── churn_prediction.py
│   ├── lifetime_value.py
│   ├── forecasting.py
│   └── evaluation.py
├── sql/
│   ├── schema.sql
│   └── queries.sql
├── models/
├── dashboard/
├── api/
├── reports/
│   └── figures/
├── tests/
├── .github/
│   └── workflows/
├── .env.example
├── .gitignore
├── requirements.txt
├── Dockerfile
├── docker-compose.yml
└── README.md
```

## Getting Started

### Prerequisites

- Python 3.11 or later
- PostgreSQL
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/teolivan/segmenta.git
cd segmenta
```

### 2. Create a Virtual Environment

```bash
python -m venv .venv
```

Activate the virtual environment.

macOS/Linux:

```bash
source .venv/bin/activate
```

Windows PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure PostgreSQL

Create a PostgreSQL database:

```sql
CREATE DATABASE segmenta_db;
```

Create a `.env` file in the project root and configure your
database credentials:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=segmenta_db
DB_USER=postgres
DB_PASSWORD=your_password
```

Database credentials must not be committed to version control.

### 5. Test the Database Connection

```bash
python src/database.py
```

### 6. Download the Dataset

Download the Online Retail II dataset from the UCI Machine
Learning Repository and place it in:

```text
data/raw/
```

## Development Roadmap

### Phase 1 — Data Foundation

- [ ] Project initialization
- [ ] Python environment configuration
- [ ] PostgreSQL database integration
- [ ] Dataset acquisition
- [ ] Database schema design
- [ ] Data ingestion pipeline
- [ ] Data cleaning and preprocessing

### Phase 2 — Exploratory Data Analysis

- [ ] Descriptive statistical analysis
- [ ] Revenue and sales analysis
- [ ] Customer behaviour analysis
- [ ] Product performance analysis
- [ ] Cohort and retention analysis
- [ ] Data visualization

### Phase 3 — Customer Segmentation

- [ ] RFM analysis
- [ ] Feature engineering
- [ ] Clustering model development
- [ ] Cluster evaluation
- [ ] Customer segment profiling

### Phase 4 — Predictive Modelling

- [ ] Customer churn definition
- [ ] Baseline model development
- [ ] Advanced classification models
- [ ] Hyperparameter optimization
- [ ] Model evaluation
- [ ] Explainable AI integration

### Phase 5 — Advanced Analytics

- [ ] Customer Lifetime Value prediction
- [ ] Revenue forecasting
- [ ] Statistical model comparison
- [ ] Business impact analysis
- [ ] Experiment tracking

### Phase 6 — Deployment

- [ ] Interactive Streamlit dashboard
- [ ] FastAPI integration
- [ ] Automated testing
- [ ] Docker containerization
- [ ] CI/CD pipeline
- [ ] Project documentation

## Results

Model performance, analytical findings, visualizations and
business recommendations will be documented here as the project
progresses.

## Limitations

- The dataset represents a single retailer and may not generalize
  to other businesses or industries.
- Historical transaction data may not reflect current consumer
  behaviour.
- Customer churn is inferred from purchasing inactivity rather than
  explicitly recorded.
- Customer lifetime value estimates depend on modelling assumptions
  and available historical data.
- Predictive relationships do not necessarily imply causation.
- Proposed business strategies require further experimental
  validation before implementation.

## Future Improvements

- Automated data ingestion and processing pipelines
- Cloud-based deployment
- Model monitoring and drift detection
- Personalized product recommendations
- Marketing campaign optimization
- A/B testing and causal inference
- Customer uplift modelling
- Automated model retraining

## Author

**Olivia von Schilling**

MSc Student in Data Science | BSc in Computer Science

Interested in machine learning, predictive analytics, responsible AI
and data-driven decision-making.

- GitHub: [teolivan](https://github.com/teolivan)
- LinkedIn: [Olivia von Schilling](https://www.linkedin.com/in/olivia-von-schilling/)

## Acknowledgements

- UCI Machine Learning Repository
- Online Retail II dataset contributors
- The open-source Python and data science communities
