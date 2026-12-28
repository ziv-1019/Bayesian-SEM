# Provincial indicators

The [four-factor model](../README.md) uses a 2016 cross-section of 31 provincial-level regions in China. Each row represents one region.

| Column | Indicator | Source |
| --- | --- | --- |
| QD1 | Minimum wage divided by the average wage in urban units | China Labour Yearbook |
| QD2 | Average annual growth rate of the minimum wage | Provincial minimum wage notices |
| CX1 | Intramural R&D expenditure as a share of regional GDP | China Statistical Yearbook on Science and Technology |
| CX2 | Invention patents granted per 10,000 residents | China National Intellectual Property Administration |
| JN1 | Share of residents aged six and older with at least a junior college education | 1% population sample survey |
| JN2 | Vocational skills certificate recipients divided by total employment | China Labour Yearbook |
| JG1 | Full-time equivalent R&D personnel in high-tech industries divided by total employment | China Statistics Yearbook on High Technology Industry |
| JG2 | Full-time equivalent R&D personnel across all industries divided by total employment | China Statistical Yearbook on Science and Technology |

## Prepare the input

1. Choose a consistent wage tier for regions with several minimum wages. Record the start and end years used to calculate QD2.
2. Standardize each column across regions to mean zero and unit sample standard deviation.
3. Save the eight codes as headers in a UTF-8 CSV or the first worksheet of an XLSX file. An optional region column can accompany the indicators.

Run `Rscript run.R check data/study.csv` from the repository root. The validator checks the column names, numeric values, missing cells, variation and matrix rank. It also checks the number of regions and the scale of each indicator.
