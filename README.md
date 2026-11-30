# AgriSense 🌾
### Agricultural Data Analysis and Crop Yield Estimation in Odisha, India

AgriSense is a data science and analytics project exploring crop production, crop yield and rainfall patterns across districts of Odisha. It brings together data preparation, exploratory analysis, PostgreSQL queries, machine-learning experiments and Power BI dashboard development.

> **Project status:** Data analysis and model evaluation are completed. Power BI dashboard development is in progress. Model results are experimental, not a production-ready forecasting service.

## Aim
To analyse historical agricultural data for Odisha, identify crop and district-level patterns, and evaluate machine-learning approaches for crop-yield estimation.

## Objectives
- Explore crop production and yield by district, crop, year and season.
- Clean and prepare crop-production and rainfall datasets.
- Use SQL to answer analytical questions about production, yield and rainfall.
- Compare regression models for yield estimation.
- Test whether rainfall features improve predictive performance.
- Communicate insights through a Power BI dashboard.

## Data used

**Crop production:** The source contains state, district, year, crop, season, area, production and yield fields. Odisha records were selected. For seasonal analysis, `TOTAL` season rows were excluded to avoid double counting. Records without usable area or production were excluded from the modelling dataset.

**Rainfall:** The rainfall source contains station/location information, district, observation date and manual daily rainfall (mm). Dates and rainfall records were cleaned and aggregated for analysis.

**Modelling data:** 1,904 Kharif observations covering 26 districts and years 2000–2005. The target `Yield_Calculated` was derived as `Production / Area`. Area and Production were excluded from model inputs to avoid target leakage.

## Workflow
1. Data cleaning and preparation of Odisha crop and rainfall records.
2. Exploratory analysis of crop, district, year and season patterns.
3. Feature preparation and construction of a Kharif modelling dataset.
4. PostgreSQL analysis of production, yield, district rankings, seasonal/yearly trends and rainfall.
5. Comparison of Linear Regression, Random Forest and Gradient Boosting.
6. Chronological evaluation: train on years through 2004 and test on 2005.
7. Power BI dashboard development.

## Machine-learning results

The final selected experiment used **District, Crop and Year_Start** as predictors. It was evaluated on the 2005 holdout (**193 observations**).

| Metric | Result |
|---|---:|
| MAE | **0.1064** |
| RMSE | **0.1574** |
| R² | **0.9058** |

### Model comparison on the 2005 holdout

| Model | MAE | RMSE | R² |
|---|---:|---:|---:|
| Random Forest | 0.1253 | 0.1779 | 0.8797 |
| Gradient Boosting | 0.1466 | 0.2032 | 0.8430 |
| Linear Regression | 0.1623 | 0.2280 | 0.8024 |

### Feature-set comparison

| Feature set | MAE | RMSE | R² |
|---|---:|---:|---:|
| District + Crop + Year | 0.1064 | 0.1574 | 0.9058 |
| With rainfall | 0.1150 | 0.1685 | 0.8921 |
| All available features | 0.1161 | 0.1680 | 0.8927 |

The district/crop/year feature set performed best on this holdout. Rainfall features did not improve the reported test metrics. This does not mean rainfall is unimportant; it means the current rainfall features and modelling setup did not add predictive value in this experiment.

## Tools and technologies
- Python, Jupyter Notebook
- Pandas and NumPy
- Scikit-learn
- PostgreSQL and pgAdmin
- Power BI Desktop
- Matplotlib, Seaborn and Plotly (where used in notebooks)

## Repository structure

```text
AgriSense/
├── Dataset/       # Source, cleaned and modelling datasets; model artefacts
├── Documents/     # Jupyter notebooks
├── Agrisense_postgre.sql
└── README.md
```

A `Dashboard/` folder can be added for the Power BI `.pbix` file and dashboard preview when ready.

## Getting started

```bash
git clone https://github.com/Blurry-123/AgriSense.git
cd AgriSense
pip install pandas numpy scikit-learn matplotlib seaborn plotly jupyter sqlalchemy psycopg2-binary
```

Open the notebooks in `Documents/` using Jupyter. To run the SQL analysis, create a PostgreSQL database and review `Agrisense_postgre.sql`. Configure credentials locally; never commit passwords or tokens.

## Limitations
- The modelling data currently covers only Kharif season and years 2000–2005.
- The final test result is based on one holdout year (2005) and 193 observations.
- Results may not generalise to later years, other seasons or changing agricultural conditions.
- Some crop/district subgroup counts are small, so subgroup error estimates may be unstable.
- Rainfall features did not improve the reported holdout score.
- Yield quality depends on the source area and production records.
- The project is an analytical prototype, not an official forecast or substitute for agronomic advice.

## Author
**Shreya Acharya** · [GitHub @Blurry-123](https://github.com/Blurry-123)

## Repository
[https://github.com/Blurry-123/AgriSense](https://github.com/Blurry-123/AgriSense)

## License
No license has been specified. Until a license is added, the repository does not automatically grant open-source reuse rights.
