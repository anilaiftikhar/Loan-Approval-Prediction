# Loan-Approval-Prediction
End-to-end loan approval analytics: MySQL analysis, Logistic Regression model (94.95% accuracy) in Python, and a 3-page Power BI dashboard.
# Loan Approval Prediction & Risk Analytics

## Problem
This project finds out which factors affect loan approval, and builds a model that predicts whether a loan will be approved.

## Dataset
- File: Loan.csv
- 20,000 synthetic (not real) loan applications
- Target: LoanApproved (0 = rejected, 1 = approved)
- Overall approval rate: 23.9%

## Tools Used
- MySQL (data analysis)
- Python: Jupyter Notebook, pandas, scikit-learn (model)
- Power BI (dashboard)

## Project Flow
MySQL (analysis) -> Python (model) -> Power BI (dashboard)

## SQL Findings
- **Debt-to-income ratio (DTI)** is the biggest factor: 15% for approved vs 48% for rejected applicants.
- **Income:** approved $102,211 vs rejected $45,641.
- **Net worth:** approved $111,829 vs rejected $59,878.
- **Education:** approval rate goes from 14.4% (High School) to 44.0% (Doctorate).
- **Age:** applicants aged 18-25 have the lowest approval rate.
- **Employment:** Unemployed 18.2%, Self-employed 27.8%, Employed 24.0%.
- **Loan duration:** about 12.8% approval for 120 months vs about 28% for 24-36 months.
- **No clear effect:** marital status, number of dependents, loan purpose, savings and checking balance.
- **Credit score:** the effect is limited. The "Good" band has only 152 applicants, so its high approval rate is not reliable.
- 498 applicants earning over $100K were still rejected. They had more bankruptcies (12.9% vs 3.8%) and more defaults (19.9% vs 8.1%).

## Model
- Algorithm: Logistic Regression
- Split: 80% train / 20% test (stratified), 4,000 test rows
- RiskScore was **not used** as a feature because it is partly derived from approval.

| Metric | Value |
|---|---|
| Accuracy | 94.95% |
| Precision | 90.54% |
| Recall | 88.08% |
| F1 Score | 89.29% |
| ROC-AUC | ~0.988 |

**Confusion matrix (test data):**

| | Predicted Approved | Predicted Rejected |
|---|---|---|
| **Actual Approved** | 842 | 114 |
| **Actual Rejected** | 88 | 2,956 |

**Top features:** TotalDebtToIncomeRatio, AnnualIncome, InterestRate, NetWorth, LoanAmount

## Dashboard
The Power BI dashboard has 3 pages.

### Overview
![Overview](dashboard/01_overview.png)
<img width="770" height="435" alt="image" src="https://github.com/user-attachments/assets/5a19e20a-a839-43db-a580-ed8df4efafac" />

### Key Factors
![Key Factors](dashboard/02_key_factors.png)
<img width="773" height="431" alt="image" src="https://github.com/user-attachments/assets/da183479-6cba-4e88-8e90-689464821845" />

### Model Results
![Model Results](dashboard/03_model_results.png)
<img width="774" height="435" alt="image" src="https://github.com/user-attachments/assets/1d6bc221-7a50-4a12-8c5e-b8f57e14c7c9" />

## Key Insights
1. Debt-to-income ratio is the strongest factor for approval.
2. Higher income and higher education increase the chance of approval.
3. Young applicants and long loan durations have lower approval rates.
4. Some factors (marital status, loan purpose) have no real effect.

## Limitations
- The data is synthetic, so real-world results may be different.
- RiskScore is partly derived from approval, so it was removed from the model.
- Logistic Regression coefficients are not fully reliable because of multicollinearity (features are related to each other).
- Dates in the data are synthetic, so no time-trend analysis was done.

## Project Structure
- `sql/` - MySQL queries
- `notebooks/` - Jupyter notebook (model)
- `data/` - dataset
- `dashboard/` - Power BI file and screenshots
