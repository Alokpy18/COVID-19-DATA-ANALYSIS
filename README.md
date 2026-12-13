# COVID-19-DATA-ANALYSIS

A multi-tool analysis of the WHO weekly COVID-19 data (2020 to 2024) using **Excel, MySQL, Python and Power BI**.

> BCA 5th semester project by **Alok Kumar Singh**, Jeevandeep Mahavidyalaya (affiliated to MGKVP), Varanasi.

---

## Overview

This project takes the WHO weekly COVID-19 cases and deaths dataset and works through a full analysis cycle: understanding the data, cleaning it, asking questions, answering them with SQL and Python, and presenting the result in dashboards. The same questions were answered in more than one tool, and the results matched.

## Dataset

| Item                        | Detail |
| Source                      | WHO COVID-19 weekly cases and deaths data ([covid19.who.int](https://covid19.who.int)) |
| Size after cleaning         | 58,560 rows × 15 columns |
| Coverage                    | 240 countries and territories |
| Period                      | 5 Jan 2020 to 1 Sep 2024 (weekly) |
| Missing values / duplicates | 0 / 0 after cleaning |

Columns added during cleaning: `Year`, `Month`, `Month_Name`, `Quarter`, `Negative_Correction_Flag`, `Death_Rate_%`.

## Tools used

| Tool                                        | Purpose |
| Microsoft Excel                             | Cleaning log, pivot tables, charts, slicer dashboard |
| MySQL                                       | Aggregation, ranking and window-function queries (`GROUP BY`, `HAVING`, CTE, `RANK`, `LAG`) |
| Python (pandas, NumPy, matplotlib, seaborn) | Cleaning, statistics, trends, rolling average, correlation, charts |
| SQLAlchemy + PyMySQL                        | Moving the cleaned DataFrame into MySQL |
| Power BI                                    | Interactive one-page dashboard with DAX measures |

## Data cleaning

| Issue                                       | Action |
| Garbled country names (encoding error)      | Re-decoded as UTF-8 |
| Namibia's country code `NA` read as missing | Filled with the ISO code `NA` |
| Gibraltar tagged as Africa                  | Corrected to Europe |
| Continent `island` / `Uncategorized`        | Mapped to real continent / renamed `Other` |
| Blank WHO region for 18 territories         | Filled with `Other` |
| Negative weekly cases (20) and deaths (13)  | Set to 0 and flagged; originals kept in a separate sheet |

## Key findings

- **776.2 million** reported cases and **7.07 million** deaths, a global crude death rate of **0.91%**.
- Most cases: **USA (103.4M), China (99.4M), India (45.0M)**.
- **2022** had the most cases (about 424M); **2021** had the most deaths (about 3.55M).
- The death rate fell from **2.36% (2020)** to **0.29% (2022)**.
- Highest death rate by region: **Afro (1.93%)**; by continent: **South America (1.98%)**. Lowest: **Western Pacific (0.20%)**.
- Peak week: week ending **25 Dec 2022** (about 44.2M cases), mostly a China reporting change.
- Correlation of new cases and new deaths: **0.36** globally and **0.55** on average at country level.

## Screenshots

### Python charts
   <img width="816" height="457" alt="Screenshot 2026-12-13 095622" src="https://github.com/user-attachments/assets/9b63f48a-54fb-4b63-bdd5-e89b448c9a0d" />
   <img width="952" height="461" alt="Screenshot 2026-12-13 095838" src="https://github.com/user-attachments/assets/fce3a7a9-8637-4b23-be54-cab5045210d9" />
   <img width="946" height="452" alt="Screenshot 2026-12-13 095903" src="https://github.com/user-attachments/assets/11322510-ca99-4622-8251-e8721677447d" />
   <img width="871" height="442" alt="Screenshot 2026-12-13 095922" src="https://github.com/user-attachments/assets/7d917691-1279-4d74-b531-8b3dc20fd6a4" />
   <img width="890" height="445" alt="Screenshot 2026-12-13 095945" src="https://github.com/user-attachments/assets/eb7ebf24-4436-4376-abf6-7143548f7d3e" />


### Excel dashboard

    <img width="485" height="285" alt="Screenshot 2026-12-09 103406" src="https://github.com/user-attachments/assets/3c576f6f-3794-4eaf-8128-db596df16c81" />

### Power BI dashboard

    <img width="610" height="344" alt="Screenshot 2026-12-02 205038" src="https://github.com/user-attachments/assets/1b1decec-fe2c-402c-893c-61c4add3f31b" />


*(Slicers set to Afro, Algeria and 2023 to show filtering.)*

## Repository structure

```
.
├── README.md
├── data/
│   └── WHO_COVID-19_cases_CLEAN_Dataset.csv
├── excel/
│   └── WHO_COVID-19_cases_CLEAN_Excel_Analysis.xlsx
├── sql/
│   └── covid_19_SQL_Analysis.sql
├── python/
│   └── covid_19_python_Analysis.py
├── powerbi/
│   └── covid_19_dashboard.pbix
├── report/
│   └── COVID-19_Data_Analysis_Project_Report.docx
└── images/
```

## How to run

**1. Python analysis**

```bash
pip install pandas numpy matplotlib seaborn sqlalchemy pymysql
python python/covid_19_python_Analysis.py
```

Keep the CSV in the same folder as the script, or update the file path in `pd.read_csv(...)`.

**2. Load the data into MySQL**

Create a database named `covid_19`. The Python script loads the cleaned data into a table called `covid_19_dataset` with `df.to_sql(...)`. Set your own MySQL username and password in the connection string. Do not commit real passwords to GitHub.

**3. Run the SQL queries**

Open `sql/covid_19_SQL_Analysis.sql` in MySQL Workbench and run it query by query. It needs MySQL 8.0 or later because it uses window functions and CTEs.

**4. Dashboards**

Open the `.xlsx` file in Excel and the `.pbix` file in Power BI Desktop.

## Limitations

- Only confirmed cases are counted, and testing differed a lot between countries.
- The death rate is a crude rate (deaths ÷ reported cases), not a true case fatality rate.
- Reporting changed over time, and the 2022 China spike is mainly a reporting effect.
- Data is weekly, so day-level patterns cannot be studied.

## Future scope

- Use population data for cases and deaths per million people.
- Add vaccination data and test its effect on the death rate.
- Shift deaths by 2 to 4 weeks to measure the lag from cases.
- Build a simple weekly forecasting model.
- Publish the dashboard online.

## Data source and credit

Data: World Health Organization, COVID-19 weekly cases and deaths. Please follow WHO's terms of use for the data.

## Author

**Alok Kumar Singh**
BCA, 5th semester, Jeevandeep Mahavidyalaya (MGKVP), Varanasi
LinkedIn / Email: *add your link here*
