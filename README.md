# 🏠 House Price Prediction & Market Analysis

## Project Overview
An end-to-end data analytics and machine learning project focused on analyzing residential property sales and predicting house prices using the Ames Housing dataset. The project combines data cleaning, exploratory data analysis, machine learning, SQL analysis, and Power BI visualization to uncover factors influencing property prices.

## Objectives
- Analyze housing market trends and property characteristics.
- Identify key factors influencing house prices.
- Build and evaluate machine learning models for price prediction.
- Perform SQL-based housing market analysis.
- Create an interactive Power BI dashboard for business insights.

## Technologies Used
- **Python:** Pandas, NumPy, Matplotlib, Seaborn, Scikit-learn
- **SQL:** MySQL
- **Visualization:** Power BI
- **Tools:** Jupyter Notebook, MySQL Workbench, Power BI Desktop

## Project Workflow

### 1. Data Cleaning & Preprocessing
- Handled missing values and duplicate records.
- Performed data type corrections.
- Applied categorical encoding.
- Prepared features for machine learning.

### 2. Exploratory Data Analysis (EDA)
- Analyzed house prices and property characteristics.
- Explored relationships between house quality, living area, neighborhood, construction year, and sale price.
- Identified patterns and trends using visualizations.

### 3. Machine Learning & Prediction
- Built and compared multiple regression models.
- Performed hyperparameter tuning.
- Evaluated model performance using MAE, RMSE, and R².
- Selected the best-performing model for house price prediction.

### 4. SQL Analysis
Performed housing market analysis using MySQL, including:
- Average and median house prices.
- Price comparison across neighborhoods.
- House prices by quality, style, and size.
- Garage, bedroom, and bathroom analysis.
- Year-wise sales trends.
- Identification of expensive, affordable, and value-for-money properties.

### 5. Power BI Dashboard
Developed an interactive dashboard featuring:
- Total houses analyzed.
- Average and median house prices.
- Average living area.
- House price comparison by neighborhood.
- House price trends by construction year.
- House style distribution.
- Living area vs. sale price analysis.
- Interactive slicers for neighborhood, house style, and year sold.

## Model Performance

**Best Model: Tuned Random Forest Regressor**

| Metric | Result |
|---|---:|
| MAE | 16,798.48 |
| RMSE | 28,042.19 |
| R² Score | 0.8975 |

The model achieved an R² score of approximately 89.75%, demonstrating strong predictive performance on the evaluation dataset.

## Key Insights
- Overall house quality is one of the strongest factors influencing sale price.
- Larger living areas generally correspond to higher property prices.
- Neighborhood significantly influences property value.
- Garage capacity, basement area, construction year, and house features contribute to pricing.
- Property characteristics can help identify houses with better value relative to their price.

## Project Structure

```text
House-Price-Prediction/
│
├── dataset/
│   └── data.csv
│
├── python/
│   └── HousePricePrediction.ipynb
│
├── sql/
│   └── HousePriceAnalysis.sql
│
├── powerbi/
│   ├── HousePriceAnalysis_Dashboard.png
│   └── HousePriceAnalysis.pbix
│
└── README.md
```

## Dataset
**Dataset:** Ames Housing Dataset

The dataset contains residential property information, including house quality, living area, neighborhood, construction year, garage features, and sale price.

**Target Variable:** `SalePrice`

Created by: Hemanth Kumar Reddy
Role: Aspiring Data Analyst
Skills: Python | SQL | Power BI | Excel | Data Analysis | Machine Learning
