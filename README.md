# Humidity and the temperature–electricity demand relationship in Texas (ERCOT, 2025)

**Blog post:** <https://gitanjali1024.github.io/ercot-humidity/reports/index.html>

## Purpose

Electricity demand in Texas rises with heat (air conditioning) and with cold (heating), and extreme demand can push the state's largely isolated grid toward emergencies. This project asks whether the temperature–demand relationship is **stronger or weaker depending on humidity**.

Using hourly 2025 data for ERCOT, the grid operator for most of Texas, I model 5 PM electricity demand as a function of temperature, dew point, and their interaction. I fit separate linear regression models for warm afternoons (≥ 65 °F) and cold afternoons (< 65 °F). The analysis includes a causal diagram (DAG), hypothesis tests on the interaction term, fitted-model visualizations, and checks of the model assumptions.


## Repository structure

```
ercot-humidity/
├── README.md
├── _quarto.yml          
├── data-prep.R          
├── reports/
│   └── index.qmd        
├── docs/                
│   ├── .nojekyll
│   └── reports/
│       ├── index.html
│       └── index_files/ 
└── data/                
    ├── raw/
    │   ├── EIA930_BALANCE_2025_Jan_Jun.csv
    │   └── EIA930_BALANCE_2025_Jul_Dec.csv
    ├── ercot_demand_2025.csv
    └── weather_2025.csv
```

## Data access

The `data/` folder is not included in this repository because of file size. To reproduce the analysis, download the raw demand files and run `data-prep.R`, which downloads the weather data itself.

### 1. Electricity demand: EIA-930 Hourly Electric Grid Monitor

Hourly electricity demand reported by the balancing authorities that operate the U.S. grid, published by the U.S. Energy Information Administration.

1. Go to <https://www.eia.gov/electricity/gridmonitor/> and open **Download Data**.
2. Under **Six-Month Files**, download the 2025 **BALANCE** files for January–June and July–December.
3. Save them as:
   - `data/raw/EIA930_BALANCE_2025_Jan_Jun.csv`
   - `data/raw/EIA930_BALANCE_2025_Jul_Dec.csv`

`data-prep.R` keeps only the ERCOT balancing authority (EIA code `ERCO`) and the `Demand (MW)` column.

### 2. Weather: ASOS airport stations via `riem`

Hourly temperature (°F) and dew point (°F) from Automated Surface Observing System (ASOS) stations, accessed through the Iowa Environmental Mesonet with the [`riem`](https://cran.r-project.org/package=riem) R package. No download or API key is needed, and `data-prep.R` retrieves the data from the riem package.

- **Stations:** Houston Intercontinental (IAH), Dallas–Fort Worth (DFW), San Antonio (SAT), Austin–Bergstrom (AUS)
- **Dates:** 1 January 2025 to 1 January 2026
- **Processing:** observations are matched to EIA's "hour ending" timestamps, averaged within each station and hour, then averaged across the four stations.


## Author

**Gitanjali Sharma**, Master of Environmental Data Science, Bren School of Environmental Science & Management, UC Santa Barbara. 

## References

**Data sources**

- U.S. Energy Information Administration. (2025). *Hourly Electric Grid Monitor (EIA-930)* [Data set]. <https://www.eia.gov/electricity/gridmonitor/>
- Iowa Environmental Mesonet, Iowa State University. *ASOS-AWOS-METAR data* [Data set]. <https://mesonet.agron.iastate.edu/request/download.phtml>
- Salmon, M. *riem: Accesses Weather Data from the Iowa Environment Mesonet* [R package]. <https://CRAN.R-project.org/package=riem>

**Literature**

- Auffhammer, M., Baylis, P., & Hausman, C. H. (2017). Climate change is projected to have severe impacts on the frequency and intensity of peak electricity demand across the United States. *Proceedings of the National Academy of Sciences, 114*(8), 1886–1891. <https://doi.org/10.1073/pnas.1613193114>
- Maia-Silva, D., Kumar, R., & Nateghi, R. (2020). The critical role of humidity in modeling summer electricity demand across the United States. *Nature Communications, 11*, 1686. <https://doi.org/10.1038/s41467-020-15393-8>
