DiaReadmit: Hospital Readmission Risk Analysis for Diabetic Patients

An analysis of 30-day hospital readmissions among diabetic patients, using Python, Excel, MySQL and Power BI.

Dashboard

Problem Statement

Patients who return to the hospital within 30 days of discharge are a major cost and quality-of-care concern. This project looks at which patient and admission factors are associated with 30-day readmission, so hospitals can see where follow-up care might matter most.

Dataset
Source: UCI Diabetes 130-US Hospitals dataset (1999-2008)
Size: 101,766 patient encounters from about 71,500 unique patients
Target: readmitted (1 = readmitted within 30 days, 0 = not). 11,357 encounters (11.2%) were readmitted within 30 days.
Lookup tables: admission type, admission source and discharge disposition, joined to the main table.

Link: https://archive.ics.uci.edu/dataset/296/diabetes+130-us-hospitals+for+years+1999-2008

Tools
Python (Pandas, NumPy): data manipulation (including missing-value handling) and exploratory data analysis (EDA)
Excel: filtering, cleaning and splitting data
MySQL: analysis queries
Power BI: interactive dashboard
Data Cleaning
Converted the ? placeholders to NaN so missing values could be counted and handled correctly.
Dropped the weight column (almost entirely missing).
Handled the remaining missing values by column type: [adjust to match what you did, for example mode or "Unknown" for categories].
Converted readmitted to a binary 0/1 outcome (1 = readmitted within 30 days).
Checked the row count after each step (101,766 rows in the final file).
SQL Analysis

Queries are in sql/queries.sql. They cover: [fill in only what you actually used, for example joins, GROUP BY aggregations, CASE statements, subqueries, CTEs, window functions].

Dashboard

The Power BI dashboard includes:

KPIs: 102K encounters, 72K distinct patients, 11.2% readmission rate, 4.40 average days in hospital, 16.02 average medications
Charts: readmission rate by age, number of medications, prior inpatient visits, admission type and race; readmitted vs not readmitted split
Slicers: gender, age, admission type

All charts use the readmission rate (share of encounters readmitted), not raw counts, so groups of different sizes can be compared fairly.

Key Findings
Prior inpatient visits matter most. Patients with 3+ prior inpatient visits were readmitted within 30 days at 25.7%, versus 14.2% for 1-2 visits and 8.4% for none (about 3x higher).
Medications: the readmission rate rises from 9.1% (0-10 medications) to 12.9% (21-30), then levels off.
Race and admission type show little difference (about 10-11%).
Possible Use

Hospitals could flag patients with 3 or more prior inpatient visits for extra follow-up at discharge.

Limitations
The dataset has no dates, so trends over time can't be analyzed.
Some groups are small (for example, ages 20-30, about 1,650 encounters), so their rates are less reliable.
This is a descriptive analysis. It shows associations and does not predict readmission or prove causes.
Each row is an encounter, so one patient can appear more than once.
Repository Structure
DiaReadmit/
├── notebooks/   cleaning notebook (.ipynb)
├── sql/         queries.sql
├── dashboard/   DiaReadmit.pbix, PDF export, dashboard.png
└── README.md
