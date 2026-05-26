# Telco Customer Churn Deep Dive
## Why Are We Losing Customers?

### End-to-End Customer Churn Analytics & Retention Strategy System

---

## Project Overview

This project analyzes customer churn in a telecom company using Python, SQL, and Power BI. The objective was not only to predict customer churn, but also to identify the root causes of churn, quantify business impact, and design actionable customer retention strategies.

Unlike traditional churn prediction projects that stop at model accuracy, this project focuses on:

- Root cause analysis
- Revenue impact
- Customer segmentation
- Risk scoring
- Retention playbook design
- Business intelligence dashboarding

---

# Business Problem

A telecom company is losing approximately **1 in 4 customers** without understanding why customers leave or which customer segments are most at risk.

### Key Challenges
- High customer churn rate
- Significant recurring revenue loss
- No targeted retention strategy
- Lack of customer risk visibility

---

# Objectives

- Analyze churn behavior across customer segments
- Identify key drivers of customer attrition
- Build a machine learning churn prediction model
- Quantify monthly revenue at risk
- Develop a churn retention playbook
- Create an interactive executive dashboard

---

# Tech Stack

| Category | Tools |
|---|---|
| Programming | Python |
| Database | MySQL |
| Visualization | Power BI |
| ML Libraries | scikit-learn |
| Data Analysis | pandas, NumPy |
| Visualization Libraries | matplotlib, seaborn |

---

# Project Workflow

```text
Raw Dataset
    ↓
Python Data Cleaning & EDA
    ↓
Machine Learning Risk Scoring
    ↓
Export churn_playbook.csv
    ↓
SQL Business Intelligence Layer
    ↓
Power BI Executive Dashboard
```

---

# Dataset Information

- Dataset: IBM Telco Customer Churn
- Total Customers: 7,043
- Features: 21
- Industry: Telecom

### Dataset Includes
- Customer demographics
- Service subscriptions
- Contract details
- Payment methods
- Monthly charges
- Churn status

---

# Exploratory Data Analysis (EDA)

The Python analysis pipeline included:
- Missing value handling
- Feature engineering
- Customer segmentation
- Churn trend visualization
- Risk pattern analysis

### Key Visualizations
- Churn rate distribution
- Churn by contract type
- Churn by tenure band
- Churn by internet service
- Churn by payment method
- Monthly charges distribution

---

# Machine Learning Model

### Model Used
Random Forest Classifier

### Model Performance

| Metric | Value |
|---|---|
| ROC-AUC | 0.820 |
| Accuracy | 79% |
| Trees | 200 |
| Train/Test Split | 80/20 |

### Important Features
- TotalCharges
- MonthlyCharges
- tenure
- Contract
- OnlineSecurity
- TechSupport

---

# Key Business Insights

## 1. Month-to-Month Contracts Are Highest Risk
- 42.7% churn rate
- Two-year contracts churn at only 2.8%

## 2. New Customers Churn Rapidly
- Customers in first 6 months show 53.3% churn
- Indicates onboarding and early experience issues

## 3. Fiber Optic Customers Show Dissatisfaction
- 41.9% churn rate
- High price but low perceived value

## 4. Electronic Check Customers Churn More
- 45.3% churn rate
- Auto-pay customers show significantly lower churn

## 5. Add-On Services Improve Retention
- Customers with Security + TechSupport churn at only 16%
- Customers without them churn around 41%

---

# Revenue Impact Analysis

| Metric | Value |
|---|---|
| Monthly Revenue at Risk | $139K+ |
| Annualized Revenue Loss | $1.67M+ |
| High-Risk Customers | 1,687 |

---

# Churn Playbook

The project created a customer retention playbook by classifying customers into actionable risk categories.

## Critical Risk Customers
### Criteria
- Month-to-month contract
- Tenure ≤ 6 months
- No add-on services

### Suggested Action
- Dedicated onboarding support
- Free OnlineSecurity trial

---

## High Value Risk Customers
### Criteria
- Monthly charges ≥ $70
- Electronic check payment
- Month-to-month contract

### Suggested Action
- Annual contract incentives
- Auto-pay migration offers

---

## Medium Risk Customers
### Criteria
- Fiber optic users
- High monthly charges
- No security/support add-ons

### Suggested Action
- Personalized bundle recommendations
- Add-on service trial campaigns

---

# SQL Business Intelligence Layer

SQL was used for:
- Revenue-at-risk analysis
- Customer segmentation
- Churn KPI generation
- Retention targeting
- Executive summary reporting

### Example SQL Analyses
- Churn by contract type
- Revenue leakage by segment
- High-risk customer identification
- Customer lifecycle analysis

---

# Power BI Dashboard

The project includes a 3-page interactive Power BI dashboard.

## Dashboard Pages

### Executive Overview
- KPI cards
- Overall churn metrics
- Revenue impact

### Root Cause Analysis
- Churn drivers
- Segment comparisons
- Retention factors

### Churn Playbook
- Risk-tier analysis
- Retention actions
- Customer-level targeting

---

# Repository Structure

```text
telco-customer-churn-analysis/
│
├── data/
│   ├── WA_Fn-UseC_-Telco-Customer-Churn.csv
│   └── churn_playbook.csv
│
├── notebooks/
│   └── telco_churn_python_analysis.ipynb
│
├── sql/
│   └── telco_churn_analysis_SQL.sql
│
├── dashboard/
│   └── telco_churn_analysis_dashboard.pbix
│
├── presentation/
│   └── Telco_Churn_Project_Presentation.pptx
│
├── screenshots/
│
└── README.md
```

---

# What Makes This Project Different

- Focuses on business impact instead of only ML accuracy
- Combines Python, SQL, and Power BI in one analytics pipeline
- Quantifies revenue risk in financial terms
- Converts ML predictions into actionable business strategies
- Simulates real-world business analytics workflow

---

# Future Improvements

- Real-time churn prediction system
- Deployment using cloud platforms
- CRM integration
- Automated customer alert system
- Advanced explainability models (SHAP)

---

# Author

### Aman Kumar
BBA Final Year  
UNO Minda Intern  
Patna, Bihar

---

# Contact

GitHub: amankumarwork96-cpu