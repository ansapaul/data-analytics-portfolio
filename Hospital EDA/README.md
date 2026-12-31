
# Hospital Appointment No-Show Analysis using Python

## Project Overview
This project focuses on analysing hospital appointment data to understand the factors associated with patients missing their scheduled appointments.

Python was used for data cleaning, exploratory data analysis (EDA), and data visualization.

## Dataset
- Dataset: Medical Appointment No Shows
- Source: Kaggle
- Original Records: 110,527
- Original Columns: 14

## Tools and Technologies
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook

## Data Cleaning
- Checked and handled missing and duplicate records.
- Removed records with invalid negative age values.
- Corrected date-related data issues.
- Prepared the dataset for analysis.

Final cleaned dataset: 110,521 rows and 14 columns.

## Exploratory Data Analysis
The analysis covered:
- Overall appointment attendance and no-show rates.
- Age and gender distribution.
- SMS reminder patterns.
- Scholarship and health conditions.
- Weekday-wise appointment attendance.
- Age-group and neighbourhood analysis.

## Key Findings
- 79.81% of patients attended their appointments.
- 20.19% of patients missed their appointments.
- The 19–30 age group had the highest no-show rate.
- Patients who received SMS reminders showed a higher no-show rate in this dataset.
- Friday recorded the highest no-show percentage among weekdays.

These findings show patterns and associations in the dataset, not proof of cause and effect.

## Project Files
- `Hospital_EDA_Project.ipynb` – Jupyter Notebook containing the analysis.
- `KaggleV2-May-2016.csv` – Original dataset.
## Visualizations

### 1. Age Distribution of Patients
![Age Distribution](images/Age%20Distribution%20of%20Patients.png)

### 2. Appointment Attendance Distribution
![Appointment Attendance](images/Appoinment%20Attendance%20Distribution.png)

### 3. Gender-Wise No-Show Percentage
![Gender Wise No Show](images/Gender_Wise%20No%20Show%20Percentage.png)

### 4. SMS Reminder vs No-Show Percentage
![SMS Reminder](images/SMS%20reminder%20vs%20No-Show%20Percentage.png)

### 5. Weekday-Wise No-Show Percentage
![Weekday Wise No Show](images/Weekday-Wise%20No%20Show%20Percentage.png)

## Conclusion
This project helped identify patterns related to missed hospital appointments using Python and exploratory data analysis. The findings can help understand appointment attendance behaviour and support further investigation.

