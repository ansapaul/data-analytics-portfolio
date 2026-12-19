# Hospital Appointment No-Show – Exploratory Data Analysis (EDA)

## Project Overview
This project explores hospital appointment records to understand patient attendance patterns and identify factors associated with missed appointments (no-shows). The analysis was carried out in Python using a Jupyter Notebook.

## Objective
- Examine the overall appointment attendance and no-show rate.
- Explore attendance patterns by age, gender, SMS reminders, scholarship status and health conditions.
- Compare no-show percentages across weekdays, age groups and neighbourhoods.
- Practice data cleaning, exploratory data analysis and data visualization.

## Dataset
- **Dataset:** Medical Appointment No Shows
- **Source/author noted in the project context:** Kaggle dataset by Joni Hoppen
- **File:** `KaggleV2-May-2016.csv`
- **Original size:** 110,527 rows and 14 columns.
- **Final size after the cleaning steps in the notebook:** 110,521 rows and 14 columns.

The dataset includes appointment and scheduled dates, age, gender, neighbourhood, scholarship, hypertension, diabetes, alcoholism, handicap, SMS reminder status and the `No-show` outcome.

## Tools and Libraries
- Python
- Jupyter Notebook
- Pandas
- NumPy
- Matplotlib
- Seaborn

## Data Cleaning
The notebook:
1. Checked missing values and duplicate records.
2. Identified one record with an invalid negative age and removed it.
3. Converted `ScheduledDay` and `AppointmentDay` to datetime.
4. Compared the appointment date and scheduled date by calendar date.
5. Removed five records where the appointment date was earlier than the scheduled date.
6. Checked the age distribution and records with age above 100.

After these steps, the notebook reports **110,521 rows and 14 columns**. The age range in the cleaned data is 0 to 115, with a mean age of approximately 37.09.

## Exploratory Data Analysis

The notebook investigates:
- Appointment attendance (`No-show`)
- Age distribution
- Gender-wise attendance
- SMS reminder status
- Scholarship status
- Hypertension and diabetes
- Alcoholism and handicap
- Appointment weekday
- Age groups
- Neighbourhood-wise attendance

## Key Findings

### Overall Attendance
- Attended (`No`): 88,207 appointments, approximately **79.81%**.
- Missed (`Yes`): 22,314 appointments, approximately **20.19%**.

### Gender
- Female no-show percentage: **20.31%**.
- Male no-show percentage: **19.96%**.
- The difference between the two groups is small.

### SMS Reminders
- No SMS received: **16.70%** no-show.
- SMS received: **27.57%** no-show.

This dataset shows a higher no-show percentage among patients who received SMS reminders. This is an observed association, not proof that SMS reminders cause missed appointments.

### Scholarship
- No scholarship: **19.80%** no-show.
- Scholarship: **23.74%** no-show.

### Health Conditions
- Hypertension: **17.30%** no-show among patients recorded with hypertension, compared with **20.90%** among those without it.
- Diabetes: **18.00%** among patients recorded with diabetes, compared with **20.36%** among those without it.
- Alcoholism: the no-show percentages were almost the same (about **20.15%** in both groups).

### Age Groups
The highest no-show percentage was in the 19–30 age group (**24.70%**), followed by 0–18 (**22.53%**). The above-60 group had the lowest no-show percentage (**15.21%**).

### Weekday
The notebook reports weekday-wise variation. Friday had a 21.23% no-show percentage, while Thursday had 19.35%. Saturday has very few records, so its percentage should be interpreted cautiously.

## Conclusion
The analysis found that approximately one in five appointments in the cleaned dataset was missed. No-show percentages varied across age groups, gender, SMS reminder status, scholarship status and selected health-condition groups. The project provided practical experience in cleaning real-world data, using Pandas for analysis and creating visualizations with Matplotlib and Seaborn.

## Project Files
- `Hospital_EDA_Project.ipynb` – Jupyter Notebook containing the analysis.
- `KaggleV2-May-2016.csv` – Dataset used by the notebook.
- `README.md` – Project documentation.

## How to Run
1. Keep the notebook and CSV file in the same project folder, or update the CSV path in the notebook.
2. Install the required libraries:
   ```bash
   pip install pandas numpy matplotlib seaborn jupyter
   ```
3. Open the notebook in Jupyter Notebook or VS Code.
4. Run the cells from top to bottom.

