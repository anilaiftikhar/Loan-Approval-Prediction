# Loan Approval Prediction & Risk Analytics

An end-to-end data analytics project exploring loan approval patterns, identifying applicant risk factors, and predicting loan approval using MySQL, Python, and Power BI.

**Project Highlights**
- 20,000 synthetic loan applications analyzed
- MySQL for data exploration and business insights
- Logistic Regression model achieving 94.95% test accuracy
- Three-page interactive Power BI dashboard

---

## 1. Business Problem

Financial institutions need to evaluate loan applications while managing credit risk. Understanding which applicant characteristics are associated with loan approval can support better risk assessment and more informed lending decisions.

This project explores loan application data to identify approval patterns, examine factors associated with rejection, and develop a machine learning model to predict approval outcomes.

## 2. Project Objectives

- Analyze loan application data using MySQL.
- Identify patterns associated with loan approval and rejection.
- Explore the relationship between applicant financial characteristics and approval outcomes.
- Build and evaluate a Logistic Regression classification model.
- Present key findings through a Power BI dashboard.

## 3. Dataset Overview

| Attribute | Description |
|---|---|
| Dataset | Loan application dataset |
| Records | 20,000 applications |
| Data type | Synthetic data |
| Target variable | `LoanApproved` |
| Target values | 0 = Rejected, 1 = Approved |
| Overall approval rate | 23.9% |

**Important:** The dataset is synthetic and does not contain real customer applications or represent the actual lending decisions of a financial institution.

## 4. Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data exploration and SQL analysis |
| Python | Data preparation and machine learning |
| Pandas | Data manipulation |
| Scikit-learn | Model training and evaluation |
| Jupyter Notebook | Analysis and model development |
| Power BI | Dashboard development and visualization |

## 5. Project Workflow

1. **SQL Analysis:** Explore applicant characteristics and identify approval patterns.
2. **Python Modeling:** Prepare the data, train a Logistic Regression model, and evaluate its performance.
3. **Power BI Visualization:** Present business insights and model results through a three-page dashboard.

## 6. SQL Analysis & Key Findings

The SQL analysis examined applicant demographics, financial indicators, employment characteristics, and loan details.

### Financial Characteristics

- **Debt-to-income ratio:** Approved applicants had an average DTI of 15%, compared with 48% for rejected applicants.
- **Annual income:** Approved applicants had an average income of $102,211, compared with $45,641 for rejected applicants.
- **Net worth:** Approved applicants averaged $111,829, while rejected applicants averaged $59,878.

### Applicant Characteristics

- **Education:** Approval rates ranged from 14.4% for High School applicants to 44.0% for Doctorate applicants.
- **Age:** Applicants aged 18–25 had the lowest approval rate.
- **Employment:** Approval rates varied across employment groups: Unemployed 18.2%, Self-employed 27.8%, and Employed 24.0%.

### Loan Characteristics

- **Loan duration:** Approval was approximately 12.8% for 120-month loans, compared with approximately 28% for 24–36-month loans.
- **Credit score:** The relationship was limited in this dataset. The Good credit-score category contained only 152 applicants, so its high approval rate should be interpreted cautiously.
- **Other variables:** Marital status, number of dependents, loan purpose, savings, and checking balance showed no clear relationship with approval in this analysis.

### High-Income Rejected Applicants

The analysis identified 498 rejected applicants earning more than $100,000.

Compared with approved applicants in the same income group, these rejected applicants had:
- Higher bankruptcy incidence: 12.9% versus 3.8%.
- Higher default incidence: 19.9% versus 8.1%.

This suggests that income alone does not explain approval outcomes; other indicators of financial risk also matter.

## 7. Machine Learning Model

A Logistic Regression classifier was developed to predict loan approval.

### Model Development

- Algorithm: Logistic Regression
- Training/testing split: 80% training and 20% testing
- Test observations: 4,000
- Splitting strategy: Stratified
- Target variable: `LoanApproved`

**Feature consideration:** `RiskScore` was excluded because it is partly derived from approval information and could introduce target leakage.

### Model Performance

| Evaluation Metric | Result |
|---|---:|
| Accuracy | 94.95% |
| Precision | 90.54% |
| Recall | 88.08% |
| F1 Score | 89.29% |
| ROC-AUC | Approximately 0.988 |

### Confusion Matrix

| Actual / Predicted | Approved | Rejected |
|---|---:|---:|
| Actual Approved | 842 | 114 |
| Actual Rejected | 88 | 2,956 |

### Important Features

The leading model features included:

1. TotalDebtToIncomeRatio
2. AnnualIncome
3. InterestRate
4. NetWorth
5. LoanAmount

**Interpretation:** The model achieved strong classification performance on the held-out test data. However, because the dataset is synthetic and the approval rate is relatively low, accuracy should not be considered sufficient on its own. The precision, recall, F1 score, and ROC-AUC provide additional performance context.

## 8. Power BI Dashboard

The Power BI dashboard consists of three pages designed to communicate the project's findings.

### Page 1 — Overview

Provides a high-level view of loan applications and approval patterns.

![Loan Approval Dashboard - Overview](assets/dashboard01_overview.png)

### Page 2 — Key Factors

Explores applicant and financial characteristics associated with loan approval.

![Loan Approval Dashboard - Key Factors](assets/dashboard02_key_factors.png)

### Page 3 — Model Results

Presents the machine learning model's evaluation and prediction results.

![Loan Approval Dashboard - Model Results](assets/dashboard03_model_results.png)

## 9. Business Recommendations

Based on the patterns observed in the dataset:

- **Evaluate debt burden:** Consider debt-to-income ratio alongside income when assessing applicants.
- **Assess financial risk holistically:** Review bankruptcy and default history rather than relying on income alone.
- **Examine loan duration:** Analyze how repayment duration relates to approval and potential risk.
- **Avoid single-factor decisions:** Consider multiple applicant characteristics rather than treating one variable as a complete measure of creditworthiness.
- **Validate predictive models:** Test models on representative real-world data before considering operational use.

These recommendations are analytical suggestions based on synthetic data, not validated lending policies.

## 10. Limitations

- The dataset is synthetic, so findings may not generalize to actual lending environments.
- The model's performance reflects this dataset and should not be interpreted as real-world lending accuracy.
- `RiskScore` was excluded due to potential target leakage.
- Some predictor variables are correlated, which can affect the interpretation of Logistic Regression coefficients.
- Dataset dates are synthetic; therefore, no meaningful time-trend analysis was performed.
- The model has not been validated for real-world deployment, fairness, or regulatory compliance.

## 11. Repository Structure

```text
Loan-Approval-Prediction/
│
├── assets/
│   ├── dashboard01_overview.png
│   ├── dashboard02_key_factors.png
│   └── dashboard03_model_results.png
│
├── dashboard/
│   └── .gitkeep
│
├── data/
│   └── loan_approval_dataset.csv
│
├── notebooks/
│   └── loan_approval_prediction.ipynb
│
├── reports/
│   └── .gitkeep
│
├── sql/
│   └── loan_approval_analysis.sql
│
└── README.md
```

## 12. How to Explore This Project

1. Review the SQL analysis in `sql/loan_approval_analysis.sql`.
2. Explore the machine learning workflow in `notebooks/loan_approval_prediction.ipynb`.
3. Access the dataset in `data/loan_approval_dataset.csv`.
4. View the three dashboard screenshots in `assets/`.

To reproduce the analysis, you will need MySQL and Python with the libraries used in the notebook. Import the CSV dataset into MySQL before running the SQL analysis.

---

**Project Focus:** Data Analytics | SQL | Python | Machine Learning | Power BI
