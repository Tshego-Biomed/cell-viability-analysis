# Camptothecin effects on HepG2 cell viability

## Project overview
This beginner R project analyses absorbance data from a third-year Medical Cell Biology practical at the University of the Witwatersrand. I used the project to practise importing, tidying, summarising, normalising and visualising experimental data.
The practical investigated HepG2 liver carcinoma cells treated with 5 µM or 10 µM camptothecin (CPT) for 24 or 48 hours. Crystal Violet (CV) and Neutral Red (NR) assays provided different measures of the cellular response. CV was used as an indicator of adherent cell biomass, while NR was used as an indicator of lysosomal dye uptake.
The practical guide originally specified MCF7 cells, but HepG2 cells were used following sample-preparation complications.

## Experimental groups and replicates
Each assay includes the following groups at each time point:
Group- Wells used
Media control-	8 pooled wells
0.005% DMSO vehicle control-	4 wells
0.01% DMSO vehicle control-	4 wells
5 µM CPT-	4 wells
10 µM CPT-	4 wells

These are technical replicate wells, not independent experimental replicates. The plate layout and treatment assignments have been checked against the experimental setup.
The 5 µM CPT group is compared with the 0.005% DMSO vehicle control, and the 10 µM CPT group with the 0.01% DMSO vehicle control. Media-control wells are pooled within each assay and time point.

## Analysis approach
The numbered scripts:
1. Load the required packages and create output folders.
2. Import the Excel plate readings and reshape them into long format.
3. Assign treatment groups and incubation times using well positions.
4. Calculate mean absorbance, standard deviation (SD) and well counts.
5. Express each treatment mean relative to the pooled media-control mean at the same time point.
6. Create bar plots with error bars.
7. Calculate exploratory Welch t-tests and Cohen's d estimates, and export the results.

Relative assay signal (%) = treatment mean absorbance / media-control mean absorbance × 100.
Error bars show treatment-well SD divided by the media-control mean and multiplied by 100. They describe variation between wells and do not incorporate uncertainty in the control mean. Values above 100% are retained because they indicate a signal above the reference control.
The figures label this normalised measurement as cell viability, but it should be interpreted as relative assay signal rather than a direct measurement of the percentage of living cells.

## Key findings
The following values are relative to the pooled media control:
CPT treatment	Time	CV signal (% of control)	NR signal (% of control)
5 µM	24 hours	58.8	69.8
10 µM	24 hours	55.5	101.6
5 µM	48 hours	60.2	22.1
10 µM	48 hours	66.3	10.9


The lowest observed CV signal was approximately 55.5% for 10 µM CPT at 24 hours. The lowest observed NR signal was approximately 10.9% for 10 µM CPT at 48 hours.
At 24 hours, the NR signal for 10 µM CPT was approximately 101.6% of the media control. This result does not establish increased cell proliferation. The reason for this pattern cannot be determined from this dataset.
The two assays showed different patterns. The findings describe this practical dataset and should not be treated as confirmed effects across independent experiments.

## Exploratory statistics and limitations
Welch t-tests compare each CPT group with the media control and its corresponding DMSO vehicle control at each time point. Cohen's d estimates describe standardised differences in absorbance. With the factor order used in the script, negative effect sizes indicate lower CPT absorbance than the comparison control.
These calculations are included as statistical learning exercises. The tests treat individual wells as observations, although the wells are technical replicates. Their p-values therefore do not establish effects across independent experimental replicates. The p-values are unadjusted for multiple comparisons, and the significance labels in the CSV files reflect those unadjusted values.
The descriptive results and plots are the main findings. Technical replication, pooled media controls and the different assay measurements limit interpretation. Large effect-size estimates should also be interpreted cautiously with few wells and no independent experimental replication.

## Repository contents
Location	Contents
01_RAW_DATA/	Required raw Excel files; currently excluded from Git by .gitignore
02_SCRIPTS/	Seven numbered R analysis scripts
03_OUTPUTS/figures/	CV and NR PNG plots
03_OUTPUTS/tables/	Generated CSV statistics tables; currently excluded from Git
Project .Rproj file	Opens the project in RStudio
README.md	Project description and run instructions
DISCLAIMER.md	Learning background and code acknowledgements

## Data availability
The data were supplied for the Wits Medical Cell Biology practical. The working project folder contains the raw Excel files, but the current Git configuration excludes them from the public repository.
To reproduce the analysis, the following original files must be available inside 01_RAW_DATA/:
- MCB III CV Prac.xlsx: sheet Absorbance 1_01, range B11:M18.
- ANAT3011A NR ASSAY RAW DATA.xlsx: sheet Sheet1, range B3:M10.
Without these files, readers can inspect the code and published figures but cannot regenerate the analysis.

## How to run
Use R and RStudio. Open the project's .Rproj file from the extracted or downloaded project folder. The working directory must be the folder containing 01_RAW_DATA, 02_SCRIPTS and 03_OUTPUTS.
Install the required packages once:
install.packages(c("readxl", "tidyverse", "rstatix"))
Restart R and ensure that no saved workspace objects have been restored. Run the scripts in this order:
```r
source("02_SCRIPTS/01_Load_packages.R")
source("02_SCRIPTS/02_Data_inspection.R")
source("02_SCRIPTS/03_Data_cleaning.R")
source("02_SCRIPTS/04_Data_summarisation.R")
source("02_SCRIPTS/05_Normalisation.R")
source("02_SCRIPTS/06_Visualisation.R")
source("02_SCRIPTS/07_Statistics.R")
``` 
If an import reports that a path does not exist, check:
getwd()
file.exists("01_RAW_DATA/MCB III CV Prac.xlsx")
file.exists("01_RAW_DATA/ANAT3011A NR ASSAY RAW DATA.xlsx")
Both file checks should return TRUE. If they do not, check the working directory and filenames.

## Generated outputs
- 03_OUTPUTS/figures/CV_viability_plot.png
- 03_OUTPUTS/figures/NR_viability_plot.png
- 03_OUTPUTS/tables/CV_stats_table.csv
- 03_OUTPUTS/tables/NR_stats_table.csv
The scripts also print summary and normalised-signal tables in the Console.

## Tools and skills practised
R, readxl, tidyverse (including ggplot2) and rstatix.
Skills practised include data importing, reshaping, treatment mapping, descriptive statistics, normalisation, plotting, writing functions and exporting results.

## Author and acknowledgements
Tshegofatso Leope
BHSc Biomedical Sciences, University of the Witwatersrand
ANAT3011A Medical Cell Biology III
Initially completed on 30 June 2026; refined in October 2026.
This is a beginner biomedical data-analysis portfolio project. Courses and AI tools supported learning and troubleshooting. See DISCLAIMER.md for further acknowledgements.