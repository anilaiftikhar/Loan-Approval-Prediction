                                               -- SECTION 1-- 
                                              --  VIEW CREATION-- 

CREATE DATABASE Financial_Risks;
USE financial_risks;
SELECT COUNT(*) FROM loan;          -- 20000 hona chahiye
SELECT ROUND(AVG(LoanApproved)*100,1) FROM loan;   -- ~24% (Python se match karna chahiye)
DESCRIBE loan;

ALTER TABLE loan
ADD COLUMN applicant_id INT AUTO_INCREMENT PRIMARY KEY FIRST;

CREATE OR REPLACE VIEW personal_profile AS
SELECT applicant_id, ApplicationDate, Age, MaritalStatus, NumberOfDependents,
       EducationLevel, EmploymentStatus, Experience, JobTenure, LoanApproved, RiskScore
FROM loan;

CREATE OR REPLACE VIEW income_wealth AS
SELECT applicant_id, AnnualIncome, MonthlyIncome, SavingsAccountBalance,
       CheckingAccountBalance, TotalAssets, TotalLiabilities, NetWorth,
       HomeOwnershipStatus, LoanApproved, RiskScore
FROM loan;

CREATE OR REPLACE VIEW credit_history AS
SELECT applicant_id, CreditScore, CreditCardUtilizationRate, NumberOfOpenCreditLines,
       NumberOfCreditInquiries, BankruptcyHistory, PreviousLoanDefaults, PaymentHistory,
       LengthOfCreditHistory, UtilityBillsPaymentHistory, LoanApproved, RiskScore
FROM loan;

CREATE OR REPLACE VIEW loan_details AS
SELECT applicant_id, LoanAmount, LoanDuration, LoanPurpose, BaseInterestRate, InterestRate,
       MonthlyLoanPayment, MonthlyDebtPayments, DebtToIncomeRatio, TotalDebtToIncomeRatio,
       LoanApproved, RiskScore
FROM loan;








                                                -- SECTION 2-- 
                                               --  PERSONAL_PROFILE-- 
DESCRIBE personal_profile;
SELECT 
COUNT(*) as total_rows,
SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS null_age,
SUM(CASE WHEN MaritalStatus IS NULL THEN 1 ELSE 0 END) AS null_MS,
SUM(CASE WHEN NumberOfDependents IS NULL THEN 1 ELSE 0 END)AS null_nod,
SUM(CASE WHEN Educationlevel IS NULL THEN 1 ELSE 0 END) AS null_EDl,
SUM(CASE WHEN EmploymentStatus IS NULL THEN 1 ELSE 0 END) AS null_EPS,
SUM(CASE WHEN Experience IS NULL THEN 1 ELSE 0 END) AS null_EXP,
SUM(CASE WHEN JobTenure IS NULL THEN 1 ELSE 0 END) AS null_JOBT,
SUM( CASE WHEN ' ' IS NULL THEN 1 ELSE 0 END)AS CSV
FROM personal_profile;
-- okkay there is no null in it-- 
-- DUPLICATES
SELECT COUNT(*) AS unique_rows
FROM (SELECT DISTINCT  JobTenure,Experience,EmploymentStatus,EducationLevel,NumberOfDependents,MaritalStatus,Age,ApplicationDate 
FROM personal_profile)
AS temp_tab;

-- there is no duplicate in it-- 
SELECT
MIN(Age) as min_age ,MAX(Age)as max_age,
MIN(NumberOfDependents) as min_NOD ,MAX(NumberOfDependents)as max_NOD,
MIN(EducationLevel) as min_EL ,MAX(EducationLevel)as max_EL,
MIN(Experience) as min_EXP ,MAX(Experience)as max_EXP,
MIN(JobTenure) as min_JT ,MAX(JobTenure)as max_JT
FROM personal_profile;
-- there seems no outlier-- 

SELECT 
    EducationLevel,
    COUNT(*) AS total_rows,
    ROUND(AVG(LoanApproved)*100,2) AS avg_loan,
    ROUND(AVG(RiskScore),2) AS avg_risk
FROM personal_profile

GROUP BY EducationLevel
ORDER BY  avg_loan desc;
-- Approval rises steadily with education: 14.44% (High School) to 44.03% (Doctorate),
-- while average risk falls from 52.21 to 47.58.

SELECT 
Age,
COUNT(*) AS total_rows,
ROUND(AVG(LoanApproved)*100,2) AS avg_loan,
ROUND(AVG(RiskScore),2) AS avg_risk
FROM personal_profile
GROUP BY Age
ORDER BY Age DESC;
-- Age has a clear effect: applicants aged 18-25 have the lowest approval (8.6%-14.0%) and highest risk (52.4-54.0),
-- while those aged 47-64 have approval of 25.5%-36.7% and risk of 48.2-49.8.
-- Ages 65+ have very few applicants, so those rows are noisy.
SELECT 
MaritalStatus,
COUNT(*) AS total_rows,
ROUND(AVG(LoanApproved)*100,2) AS avg_loan,
ROUND(AVG(RiskScore),2) AS avg_risk
FROM personal_profile
GROUP BY MaritalStatus
ORDER BY avg_loan DESC;
-- (Marital status query)
-- Marital status has almost no effect: approval stays within 22.4%-24.5% and risk within 50.5-51.0 for all groups.
SELECT 
NumberOfDependents,
COUNT(*) AS total_rows,
ROUND(AVG(LoanApproved)*100,2) AS avg_loan,
ROUND(AVG(RiskScore),2) AS avg_risk
FROM personal_profile
GROUP BY NumberOfDependents
ORDER BY avg_risk DESC;

-- NumberOfDependents shows no consistent pattern: approval ranges 22.5%-25.2% and risk 50.4-51.2.

SELECT
EmploymentStatus,
COUNT(*) AS total_rows,
ROUND(AVG(LoanApproved)*100,2) AS avg_loan,
ROUND(AVG(RiskScore),2) AS avg_risk
FROM personal_profile
GROUP BY EmploymentStatus
ORDER BY avg_risk DESC;

-- Unemployed applicants have the lowest approval (18.19%) and the highest risk (53.95).
-- Self-employed have the highest approval (27.84%) but higher risk (52.46) than employed (50.35, approval 24.00%).
SELECT
JobTenure,
COUNT(*) AS total_rows,
ROUND(AVG(LoanApproved)*100,2) AS avg_loan,
ROUND(AVG(RiskScore),2) AS avg_risk
FROM personal_profile
GROUP BY JobTenure
ORDER BY avg_risk DESC;

-- JobTenure has a weak effect: for tenures with 650+ applicants, approval ranges 22.1%-25.7% and risk 50.2-51.2.
-- Tenures above 12 years have very few applicants (28 or fewer), so they are unreliable.
-- CORELATIONS-- 
-- LOAN APPROVED
SELECT
LoanApproved,
ROUND(AVG(Age), 1) AS total_AGE,
ROUND(AVG(NumberOfDependents),1) AS total_nod,
ROUND(AVG(Experience),1) AS EXP,
ROUND(AVG(JobTenure),1) AS JT
FROM personal_profile
GROUP BY LoanApproved;

-- Approved applicants are older (42.7 vs 38.8 years) and have about 3.8 more years of experience (20.4 vs 16.6).
-- Dependents (1.5) and job tenure (5.0) are identical in both groups.


-- SECTION 2 SUMMARY: Education, age and experience show the clearest link with approval and risk.
-- Employment status matters moderately (unemployed are worst). Marital status, dependents and job tenure have little to no effect.







                                              -- SECTION 3--
                                             --  LOAN DETAILS-- 
DESCRIBE loan_details;

SELECT
COUNT(*) AS total_rows,
SUM( CASE WHEN LoanAmount IS NULL THEN 1 ELSE 0 END) AS Nla,
SUM( CASE WHEN LoanDuration IS NULL THEN 1 ELSE 0 END) AS Nld,
SUM( CASE WHEN LoanPurpose IS NULL THEN 1 ELSE 0 END) AS Nlp,
SUM( CASE WHEN  BaseInterestRate IS  NULL THEN 1 ELSE 0 END) AS Nbir,
SUM( CASE WHEN InterestRate IS NULL THEN 1 ELSE 0 END) AS Nir,
SUM( CASE WHEN MonthlyLoanPayment IS NULL THEN 1 ELSE 0 END) AS Nmlp,
SUM( CASE WHEN MonthlyLoanPayment IS NULL THEN 1 ELSE 0 END) AS Nmlp,
SUM( CASE WHEN MonthlyDebtPayments IS NULL THEN 1 ELSE 0 END) AS Nmdp,
SUM( CASE WHEN DebtToIncomeRatio IS NULL THEN 1 ELSE 0 END) AS Ndir,
SUM( CASE WHEN TotalDebtToIncomeRatio IS NULL THEN 1 ELSE 0 END) AS Ntdir
FROM loan_details;
-- zero null values-- 

SELECT COUNT(*) AS unique_rows
FROM ( SELECT DISTINCT TotalDebtToIncomeRatio, DebtToIncomeRatio, MonthlyDebtPayments, 
MonthlyLoanPayment, InterestRate, BaseInterestRate, LoanPurpose, LoanDuration, LoanAmount
FROM loan_details) AS temp_tab;
-- all rows are unique-- 
select 
min(TotalDebtToIncomeRatio) as min_tdtir, max(TotalDebtToIncomeRatio) as max_tdir,
min(DebtToIncomeRatio) as min_dtir , max(DebtToIncomeRatio) as max_dtir,
min(MonthlyDebtPayments) as min_mdp , max(MonthlyDebtPayments) as max_mdp,
min(MonthlyLoanPayment) as min_mlp , max(MonthlyLoanPayment) as max_mlp,
min(InterestRate) as min_ir, max(InterestRate) as max_ir,
min(BaseInterestRate) as min_bir, max((BaseInterestRate)) as max_bir,
min(LoanPurpose) as min_lp, max(LoanPurpose) as mex_lp,
min(LoanDuration) as min_ld, max( LoanDuration) as max_ld,
min(LoanAmount) as min_la , max(LoanAmount) as max_la
from loan_details;
-- All loan features are positive and realistic: LoanAmount $3,674-$184,732 over 12-120 months,
-- InterestRate 11.3%-44.7%, BaseInterestRate 13.0%-40.5%, MonthlyDebtPayments $50-$2,919.
-- TotalDebtToIncomeRatio goes up to 4.65 (465% of income), which signals severe financial strain for a few applicants.
SELECT
LoanDuration,
count(*) as total_rows,
round(avg(LoanApproved*100),1)as Lap,
round(avg(RiskScore),1) as RS
from loan_details
group by LoanDuration
order by RS desc;
-- Approval drops and risk rises with longer loans: 24-36 month loans have the best approval (28.2%-28.3%) and lowest risk (50.3-50.4),
-- while 84-120 month loans have only 10.8%-17.5% approval and the highest risk (51.4-52.2).
SELECT
LoanPurpose,
COUNT(*) AS total_rows,
ROUND(AVG(LoanApproved*100),1) as Lap,
ROUND(AVG(RiskScore),1) as RS
from loan_details
group by LoanPurpose
order by RS desc;
-- LoanPurpose is a weak predictor: approval ranges only 22.3%-25.3% and risk 50.5-51.1.
-- Education has the best approval (25.3%); Other has the lowest approval (22.3%) and highest risk (51.1).

SELECT
LoanApproved,
ROUND(AVG(BaseInterestRate*100),2)AS AVG_BASE_INTREST,
ROUND(AVG(InterestRate*100),2)AS AVG_INTRST,
ROUND(AVG(LoanAmount),0)AS AVG_LA,
ROUND(AVG(TotalDebtToIncomeRatio)*100) AS AVG_DEBT_INC_RATIO
FROM loan_details
group by LoanApproved;
-- (Approved vs rejected: interest, loan amount, DTI)
-- TotalDebtToIncomeRatio is a major deciding factor: approved applicants average 15% vs 48% for rejected.
-- Approved applicants also ask for smaller loans ($19,145 vs $26,685) and get lower interest rates (21.64% vs 24.62%).

SELECT
RiskScore,
ROUND(AVG(BaseInterestRate*100),2)AS AVG_BASE_INTREST,
ROUND(AVG(InterestRate*100),2)AS AVG_INTRST,
ROUND(AVG(LoanAmount),0)AS AVG_LA,
ROUND(AVG(TotalDebtToIncomeRatio)*100) AS AVG_DEBT_INC_RATIO
FROM loan_details
group by RiskScore;
-- Most higher-risk scores (about 45+) have a TotalDebtToIncomeRatio of 37%-59%, interest rates of 24%-27% and loans of about $24k-$31k.
-- Most lower-risk scores (below 45) have DTI of 9%-26%, interest rates of 18%-23% and loans of about $15k-$24k.
-- A few rows (e.g. RiskScore 78 with DTI 119%) are outliers because the groups are very small.
SELECT
LoanApproved,
ROUND(AVG(MonthlyDebtPayments),1) AS AVG_MDP,
ROUND(AVG(MonthlyLoanPayment),1)AS AVG_MLP
FROM loan_details
group by LoanApproved;
-- (Monthly payment query)
-- Rejected applicants carry a heavier payment load: new loan installment $981.3 vs $689.8 for approved,
-- and existing monthly debt payments $463.8 vs $424.1.

-- -- INSIGHT: Applicants requesting smaller loan amounts with lower interest rates, shorter
 -- repayment durations, and low existing debt burdens have significantly higher approval odds 
--  and lower RiskScores. Conversely, borrowers seeking long-term repayment or already carrying
--  heavy debt face much lower chances of approval.









                                             -- SECTION 4-- 
                                            --  INCOME_WEALTH-- 
DESCRIBE income_wealth;
SELECT
MIN(HomeOwnershipStatus)AS min_home_ownership, MAX(HomeOwnershipStatus) AS max_home_ownership,
MIN(NetWorth)min_networth, MAX(NetWorth)AS max_networth,
MIN(TotalLiabilities)AS min_liabilities ,MAX(TotalLiabilities)AS max_liabilities,
MIN(TotalAssets)AS min_assests, MAX(TotalAssets)AS max_assests,
MIN(CheckingAccountBalance)AS min_accountbalance, MAX(CheckingAccountBalance)AS max_accountbalance,
MIN(SavingsAccountBalance)AS min_saving_account_blnc, MAX(SavingsAccountBalance)AS max_saving_account_blnc,
MIN(MonthlyIncome)AS min_mth_income, MAX(MonthlyIncome)As max_month_income,
MIN(AnnualIncome)AS min_annual_income, MAX(AnnualIncome)AS max_month_income
FROM income_wealth;
-- All income and wealth values are positive with no impossible values:
-- NetWorth $1,000-$2.60M, TotalAssets $2,098-$2.62M, TotalLiabilities $372-$1.42M, AnnualIncome $15,000-$485,341.
-- MonthlyIncome is capped at $25,000 even though the top AnnualIncome / 12 is about $40,445,
-- so very high earners may have a capped monthly figure.
SELECT
LoanApproved,
COuNT(*) AS totoal_rows,
ROUND(AVG(AnnualIncome)) AS annul_incme,
ROUND(AVG(MonthlyIncome)) AS mnthly_incme
FROM income_wealth
group by LoanApproved;
-- Income is one of the strongest predictors of approval: approved applicants earn more than double
-- ($102,211/yr, $8,445/mo vs $45,641/yr, $3,776/mo for rejected).
-- Overall approval rate is 23.9% (4,780 approved vs 15,220 rejected).

SELECT * FROM(SELECT
applicant_id,HomeOwnershipStatus,NetWorth,LoanApproved,RiskScore,
rank()over(partition by HomeOwnershipStatus order by NetWorth desc)as wealth_rank
from income_wealth) AS RANKED_DATA
WHERE wealth_rank<=3;
select 
LoanApproved,
round(avg(SavingsAccountBalance))as svg_acct_blnc,
round(avg(CheckingAccountBalance))as chk_acct_blnc
from income_wealth
group by LoanApproved;

-- Cash balances have no effect on approval: savings ($4,957 vs $4,942) and checking ($1,785 vs $1,782)
-- are almost identical for approved and rejected applicants.
-- Lenders seem to focus on income and debt burden rather than cash reserves.
select 
RiskScore,
round(avg(SavingsAccountBalance))as svg_acct_blnc,
round(avg(CheckingAccountBalance))as chk_acct_blnc
from income_wealth
group by RiskScore
order by RiskScore ASC;
-- No clear pattern between account balances and RiskScore: savings and checking move up and down randomly
-- across risk scores, so cash balances are not linked to risk.

select
LoanApproved,
round(avg(TotalAssets))as ttl_asst,
round(avg(TotalLiabilities))as ttl_liabty,
round(avg(NetWorth))as ttl_nt_worth,
round(avg(HomeOwnershipStatus))as H_ownrshp_stts
from income_wealth
group by LoanApproved;

-- (Assets, liabilities, net worth: approved vs rejected)
-- Approved applicants have much higher net worth ($111,829 vs $59,878) and total assets ($136,628 vs $84,508),
-- and slightly lower liabilities ($33,771 vs $37,032).

SELECT 
    HomeOwnershipStatus,
    COUNT(*) AS total_applicants,
    ROUND(AVG(LoanApproved) * 100, 1) AS approval_pct,
    ROUND(AVG(RiskScore), 1) AS avg_risk
FROM income_wealth
GROUP BY HomeOwnershipStatus
ORDER BY approval_pct DESC;
-- -- -- INSIGHT: Homeowners achieve the highest loan approval rates and lowest risk scores, 
-- followed by mortgage holders. Renters experience lower approval rates and higher risk, with 'Other' 
-- housing statuses ranking lowest overall.


WITH RICH_REJECTED AS (
    SELECT * 
    FROM loan
    WHERE AnnualIncome > 100000 AND LoanApproved = 0
)
SELECT 
    COUNT(*) AS total_rich_rejected,
    ROUND(AVG(CreditScore), 0) AS avg_credit_score,
    ROUND(AVG(TotalDebtToIncomeRatio) * 100, 1) AS avg_dti_pct,
    ROUND(AVG(RiskScore), 1) AS avg_risk
FROM RICH_REJECTED;

-- FINDING WHY RICH GOT REJECTED
WITH rich_applicants as(
SELECT * FROM
loan
where AnnualIncome>100000 
)
SELECT
LoanApproved,
count(*) as total_applicants,
ROUND(AVG(CreditScore), 0) AS avg_credit_score,
    ROUND(AVG(TotalDebtToIncomeRatio) * 100, 1) AS avg_dti_pct,
    ROUND(AVG(BankruptcyHistory) * 100, 1) AS bankruptcy_pct,
    ROUND(AVG(PreviousLoanDefaults) * 100, 1) AS prev_default_pct,
    ROUND(AVG(CreditCardUtilizationRate) * 100, 1) AS cc_utilization_pct,
    ROUND(AVG(RiskScore), 1) AS avg_risk_score
from rich_applicants
group by LoanApproved;
-- (Rich applicants: approved vs rejected)
-- Among high-income applicants (above $100,000), 2,012 were approved and 498 rejected (about 80% approved).
-- Rejected ones have 3x the bankruptcy rate (12.9% vs 3.8%), 2.5x the previous default rate (19.9% vs 8.1%),
-- higher DTI (19.5% vs 10.9%) and a lower credit score (570 vs 586). Credit card utilization is the same (about 28%).
-- So even high income cannot offset a bad credit history.






                                         -- SECTION 5-- 
DESCRIBE credit_history;
-- i am assuming there are  no nulls in this data
-- here i am gonna get information about outliers 
-- nd i am also assuming that therre are no outliers
-- i a moving to original analysis
SELECT
LoanApproved,
ROUND(AVG(NumberOfCreditInquiries),1) AS AVG_credit_inquiries,
ROUND(AVG(NumberOfOpenCreditLines),1) AS AVG_open_credit_lines,
ROUND(AVG(CreditCardUtilizationRate)*100,1) AS AVG_card_utilization_pct,
ROUND(AVG(LengthOfCreditHistory),1) AS AVG_length_credit_history,
ROUND(AVG(CreditScore)) AS AVG_credit_score
FROM credit_history
GROUP BY LoanApproved;

-- Credit inquiries (1.0 vs 1.0), open credit lines (3.0 vs 3.0) and card utilization (28.3% vs 28.7%) are the same in both groups.
-- Approved applicants have a slightly longer credit history (16.5 vs 14.5 years) and a slightly higher credit score (585 vs 568),
-- but the gaps are small, so credit score and history are only weak factors for approval.

SELECT
LoanApproved,
ROUND(AVG(BankruptcyHistory),2) AS BANKRUPTRY_HISTORY,
ROUND(AVG(PreviousLoanDefaults),2)AS LOAN_DEFAULTS,
ROUND(AVG(PaymentHistory),2)AS PAYMENT_HIST,
ROUND(AVG(UtilityBillsPaymentHistory),2)AS UTILITTY_PAYMENT_HIST
FROM credit_history
group by LoanApproved;
-- (Bankruptcy, defaults, payment history: approved vs rejected)
-- Approved applicants have a lower bankruptcy rate (2% vs 6%) and fewer previous loan defaults (7% vs 11%).
-- Payment history (24.27 vs 23.91) and utility bill payment history (0.80 vs 0.80) are almost identical,
-- so bankruptcy and previous defaults are the main credit-history factors behind rejection.

 SELECT
RiskScore,
ROUND(AVG(BankruptcyHistory),2) AS BANKRUPTRY_HISTORY,
ROUND(AVG(PreviousLoanDefaults),2)AS LOAN_DEFAULTS,
ROUND(AVG(PaymentHistory),2)AS PAYMENT_HIST,
ROUND(AVG(UtilityBillsPaymentHistory),2)AS UTILITTY_PAYMENT_HIST
FROM credit_history
group by Riskscore
order by RiskScore desc;
-- riskscore is high for those whose bankruptryhistory score is high and payment history score is low

---- -- SUMMARY OBJECTIVE: With the exploratory analysis complete across all attributes, this final synthesis 
-- identifies the profiles with the highest loan approval odds and lowest risk, alongside the high-risk profiles 
-- with the lowest chances of approval.







                                             -- SECTION 6-- 
											-- CONCLUSION--      
-- SECTION 6 --
-- FINAL CONCLUSION (20,000 applicants, overall approval rate 23.9%)
--
-- 1. STRONGEST FACTORS (large gap between approved and rejected applicants)
--    - Debt burden: TotalDebtToIncomeRatio is the biggest separator (15% approved vs 48% rejected).
--      Monthly loan payment is also lower for approved applicants ($690 vs $981).
--    - Income and wealth: approved applicants earn more than double ($102,211 vs $45,641 per year)
--      and have nearly double the net worth ($111,829 vs $59,878).
--    - Loan terms: approved applicants ask for smaller loans ($19,145 vs $26,685) at lower interest rates
--      (21.64% vs 24.62%). Loans of 84-120 months have only 10.8%-17.5% approval, versus about 28% for 24-36 months.
--    - Credit behaviour: bankruptcy (2% vs 6%) and previous loan defaults (7% vs 11%) are lower for approved applicants.
--
-- 2. MODERATE FACTORS
--    - Education: approval rises from 14.4% (High School) to 44.0% (Doctorate), and risk falls from 52.2 to 47.6.
--    - Age and experience: applicants aged 18-25 have the lowest approval (8.6%-14.0%) and highest risk;
--      approved applicants are older (42.7 vs 38.8 years) with more experience (20.4 vs 16.6 years).
--    - Employment: unemployed applicants have the lowest approval (18.2%) and highest risk (53.95).
--
-- 3. WEAK FACTORS
--    - Credit score (585 vs 568), credit history length (16.5 vs 14.5 years), home ownership (20.5%-25.2% approval)
--      and job tenure show only small differences.
--
-- 4. NO MEANINGFUL EFFECT
--    - Marital status, number of dependents, loan purpose, savings and checking balances,
--      credit inquiries, open credit lines, credit card utilization, payment history and utility bill history.
--
-- 5. HIGH INCOME IS NOT ENOUGH
--    - Among applicants earning above $100,000, 498 were still rejected. Compared with approved high earners,
--      they have 3x the bankruptcy rate (12.9% vs 3.8%), 2.5x the default rate (19.9% vs 8.1%) and higher DTI (19.5% vs 10.9%).
--
-- NOTES AND LIMITATIONS
--    - These are group averages, so they show association, not proof of cause.
--    - RiskScore looks closely tied to LoanApproved (approved applicants show scores in steps of 0.8), so it may be
--      partly derived from the approval outcome. It was therefore excluded from the model features in Python.
--    - Nulls were checked in Python (0 nulls). Small groups (e.g. age 65+, job tenure above 12 years) are unreliable.
--
-- NEXT STEP: The Python model tests whether these SQL findings hold, using feature importance
--    and a Logistic Regression classifier for LoanApproved.
