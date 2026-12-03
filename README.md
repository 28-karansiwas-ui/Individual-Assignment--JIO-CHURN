# Jio Telecom Customer Churn Analysis

## Project Overview

This project analyses customer churn in the Jio Telecom dataset using Python and SQL. The purpose is to understand customer behaviour, identify patterns linked with churn, and highlight areas where customer retention can be improved.

The analysis includes data cleaning, descriptive statistics, exploratory data analysis (EDA), visualisations, and multiple linear regression models. SQL queries are also included to demonstrate how the dataset can be explored using database commands.

## Dataset

The dataset used for this project is available in the following GitHub repository:

**Dataset source:** [Jio Customer Churn Analysis – KOMAL-3008](https://github.com/KOMAL-3008/Jio-Customer-Churn-Analysis-Using-Tableau)

The dataset contains customer details such as tenure, contract type, internet service, payment mode, monthly charges, total charges, and churn status.

The working dataset contains **7,043 customer records and 21 columns**. A cleaned version is included in this project. During cleaning, 11 blank or space-only values in `TotalCharges` were identified for customers with zero tenure and replaced with 0. No customer records or columns were removed.

## Tools Used

- **Python:** Data cleaning, descriptive statistics, EDA, visualisation, and regression analysis
- **Pandas and NumPy:** Data handling and calculations
- **Matplotlib and Seaborn:** Graphs and visualisations
- **Statsmodels:** Multiple linear regression
- **SQL (SQLite-compatible):** Data queries and business-focused analysis
- **Jupyter Notebook:** Running and documenting the Python analysis

## Project Files

| File / Folder | Description |
|---|---|
| `Jio_Telecom_Churn_Analysis.ipynb` | Main Jupyter Notebook containing the Python analysis |
| `jio_telecom_churn_analysis_python_only.py` | Python script for running the analysis outside the notebook |
| `Jio_Telecom_Churn_SQL_Lecture_Format.sql` | SQL queries arranged in the style of the class SQL lectures |
| `Jio_Telecom_Churn_Cleaned.csv` | Cleaned dataset used for analysis |
| `Jio_Telecom_Churn_Cleaning_Report.txt` | Summary of data quality checks and cleaning steps |
| `datacleanreport.docx` | Word version of the data cleaning report |
| `graph report.docx` | Word report containing all 15 Python graphs with short interpretations |
| `Business_Data_Analytics_Assignment_Deliverables.docx` | Supporting assignment document |
| `jio_churn_outputs/` | Graphs, summary tables, regression outputs, and other analysis results |

## Data Cleaning

The following checks and steps were performed:

1. Checked the dataset structure, data types, and dimensions.
2. Removed unnecessary leading and trailing spaces from text values.
3. Checked for missing values, including blank or space-only entries.
4. Converted `TotalCharges` into a numeric column.
5. Replaced 11 blank `TotalCharges` values with 0 because those records had zero tenure.
6. Checked for duplicate rows and duplicate customer IDs.
7. Checked numerical variables for potential outliers using the IQR method.
8. Kept `customerID` as an identifier and retained the original Yes/No churn values for reporting.

The cleaned dataset contains 7,043 rows and 21 columns, with no remaining missing values.

## Analysis Performed

### 1. Descriptive Statistics and EDA

The analysis examines customer tenure, monthly charges, total charges, and customer characteristics. It also compares churn across:

- Contract type
- Internet service
- Payment mode
- Customer tenure
- Monthly charges

### 2. Graphs and Visualisations

The Python analysis produced 15 graphs covering:

1. Missing values heatmap
2. Numerical variable boxplots
3. Churn count
4. Tenure distribution
5. Monthly charges distribution
6. Churn by contract type
7. Churn by internet service
8. Churn by payment mode
9. Tenure by churn
10. Monthly charges by churn
11. Tenure versus monthly charges
12. Correlation heatmap
13. Regression model comparison
14. Residual plot
15. Actual versus predicted values

The `graph report.docx` file contains these graphs along with a short interpretation of each one.

### 3. Regression Analysis

Two multiple linear regression models were developed:

- Model 1: Without an interaction term
- Model 2: With an interaction between tenure and contract type

The models were compared using R-squared, adjusted R-squared, AIC, BIC, RMSE, and MAE. The interaction model performed slightly better on the reported comparison measures. However, the overall model performance is modest. Since churn is a binary outcome, the linear probability model has limitations and its predictions should be interpreted carefully. The results show associations and should not be treated as proof of causation.

### 4. SQL Analysis

The SQL file contains SQLite-compatible queries covering table creation, selecting data, filtering, distinct values, aliases, aggregate functions, grouping, sorting, conditional statements, and joins. The later queries apply these concepts to customer churn questions.

## Key Findings

- The overall customer churn rate in the dataset is approximately **26.54%**.
- Customers on pay-as-you-go contracts have a higher churn rate than customers on one-year and two-year contracts.
- Customers with Jio True 5G service show a higher churn rate than customers with JioFiber in this dataset.
- Customers who churned had lower average tenure than customers who stayed.
- Customers who churned had higher average monthly charges than customers who stayed.
- Automatic bank transfer and credit card payment groups show lower churn rates than the UPI payment group in this dataset.

These are patterns observed in the dataset and do not establish that any one factor directly causes churn.

## How to Run the Python Analysis

1. Download or clone this repository.
2. Install the required Python packages:

   ```bash
   pip install pandas numpy matplotlib seaborn statsmodels jupyter
   ```

3. Keep the cleaned CSV in the project folder, or update the dataset path in the notebook/script if it is stored elsewhere.
4. Open `Jio_Telecom_Churn_Analysis.ipynb` in Jupyter Notebook or JupyterLab.
5. Run the notebook cells in order.

The SQL file can be opened and executed using SQLite-compatible software. Update the file path or table-loading step if your SQL environment uses a different database setup.

## Project Objective

The overall objective is to use data analysis to understand customer churn patterns and provide useful insights that can support customer retention decisions for Jio Telecom.

---

**Note:** This is an academic data analysis project. The findings are based on the dataset linked above and the cleaning and analysis steps documented in this repository.
