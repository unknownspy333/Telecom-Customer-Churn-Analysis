# Telecom Customer Churn Analysis

A data analytics project that explores telecom customer data to understand churn patterns, identify customer groups with higher churn, and present findings through Excel, SQL, Python, visualizations, and Power BI.

**Author:** Pratik Thombre

## Project Overview

Customer churn occurs when customers stop using a company's services. This project analyzes the Telco Customer Churn dataset to understand how factors such as contract type, tenure, monthly charges, internet service, and payment method relate to customer churn.

### Project Objectives

- Explore the telecom customer dataset and understand its structure.
- Clean the data and prepare it for analysis.
- Perform customer and churn analysis using SQL.
- Conduct exploratory data analysis (EDA) using Python.
- Create visualizations to communicate important patterns.
- Build an interactive dashboard in Power BI.
- Derive business insights that may help inform customer-retention strategies.

## Dataset

- **Dataset:** Telco Customer Churn
- **Records:** 7,043 customers
- **Columns:** 21
- **Target column:** `Churn`
- **Files:** `1.Dataset/raw_data.csv` and `1.Dataset/cleaned_data.csv`

The dataset includes customer demographics, services, contract details, tenure, billing information, and churn status.

## Tools & Technologies

- **Microsoft Excel** – data exploration
- **MySQL** – data validation, customer analysis, churn analysis, and business queries
- **Python** – data cleaning, exploratory data analysis, and visualization
- **Pandas & NumPy** – data manipulation
- **Matplotlib & Seaborn** – data visualization
- **Power BI** – dashboard development
- **Jupyter Notebook** – Python analysis workflow

## Repository Structure

```text
Telecom-Customer-Churn/
│
├── 1.Dataset/
│   ├── raw_data.csv
│   └── cleaned_data.csv
│
├── 2.Excel/
│   └── Data_exploration.xlsx
│
├── 3.SQL/
│   ├── 01_create_database.sql
│   ├── 02_data_validation.sql
│   ├── 03_customer_analysis.sql
│   ├── 04_churn_analysis.sql
│   └── 05_business_insights.sql
│
├── 4.Python/
│   ├── 1-data_exploration.ipynb
│   ├── 2-data_cleaning.ipynb
│   ├── 3-EDA.ipynb
│   └── 4-data_visulization.ipynb
│
├── 5.Visulizations/
│   ├── 01_churn_distribution.png
│   ├── 2.Churn By contract.png
│   ├── 3. Customer tenure.png
│   ├── 4. Monthly charges.png
│   └── 5.Correlation heatmap.png
│
└── 6.PowerBi/
    └── Telecom_Churn_Dashboard.pbix
```

## Project Workflow

1. **Excel – Data Exploration:** Open and inspect the dataset to understand its columns and values.
2. **Python – Data Cleaning:** Load the raw CSV, inspect missing values and duplicates, validate data types, handle blank `TotalCharges` values, and export the cleaned dataset.
3. **SQL – Data Analysis:** Create the database and customer table, validate the imported data, and run queries for customer trends and churn patterns.
4. **Python – EDA:** Explore churn across contract types, tenure, monthly charges, payment methods, and customer demographics.
5. **Visualization:** Generate charts to communicate the analysis.
6. **Power BI:** Open the `.pbix` file to explore the project dashboard.

## Key Findings

The following findings are based on the analysis recorded in this project:

- **Total customers:** 7,043
- **Overall churn rate:** approximately **26.54%**
- **Highest-churn contract group:** Month-to-month
- **Lowest-churn contract group:** Two-year
- **Payment method with the highest churn:** Electronic check
- **Senior-citizen churn rate:** 41.68%
- **Non-senior-citizen churn rate:** 23.61%

These are observed associations in this dataset and should not be interpreted as proof that any one factor causes churn.

## Business Recommendations

- Investigate why newer customers are more likely to leave and consider improving early customer onboarding.
- Review retention strategies for month-to-month customers.
- Examine the billing and payment experience for customers using electronic checks.
- Review service and support experiences among customers with higher churn.
- Use customer segments and churn indicators to prioritize retention analysis.

## How to Run the Project

### 1. Clone the repository

```bash
git clone https://github.com/unknownspy333/Telecom-Customer-Churn.git
cd Telecom-Customer-Churn
```

Replace `YOUR_USERNAME` with your GitHub username.

### 2. Run the Python notebooks

Install the required Python libraries:

```bash
pip install pandas numpy matplotlib seaborn jupyter
```

Start Jupyter Notebook:

```bash
jupyter notebook
```

Open the notebooks in the `4.Python` folder. If running them from a different location, update the dataset and output paths in the notebooks to match your local folder structure.

### 3. Run the SQL scripts

1. Open MySQL Workbench or another MySQL client.
2. Run `01_create_database.sql` to create the database and table.
3. Import `cleaned_data.csv` into the `customers` table, mapping the CSV columns to the table columns.
4. Run the remaining SQL scripts in numerical order.

### 4. Open the Power BI dashboard

Open `6.PowerBi/Telecom_Churn_Dashboard.pbix` in Microsoft Power BI Desktop. If Power BI requests the dataset location, update the data source path to the CSV file in your local repository.

## Visualizations

The `5.Visulizations` folder contains the charts generated during the analysis, including:

- Churn distribution
- Churn by contract
- Customer tenure
- Monthly charges
- Correlation heatmap

## Future Improvements

- Add more detailed customer segmentation and retention analysis.
- Track churn metrics through a regularly refreshed dataset.
- Improve the dashboard with additional drill-through and filtering features.
- Explore predictive modeling to estimate customer churn risk.

## Author

**Pratik Thombre**

- GitHub: [https://github.com/unknownspy333]
- LinkedIn: [https://www.linkedin.com/in/pratik-thombre/]

---

If you find this project useful, feel free to star the repository.
