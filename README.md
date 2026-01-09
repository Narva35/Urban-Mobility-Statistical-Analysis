# 📊 Urban Mobility Statistical Analysis

<div align="center">

**Comprehensive statistical analysis of urban mobility patterns using Octave/MATLAB**

[![Octave](https://img.shields.io/badge/Octave-0790C0?style=for-the-badge&logo=octave&logoColor=white)](https://www.gnu.org/software/octave/)
[![MATLAB](https://img.shields.io/badge/MATLAB-0076A8?style=for-the-badge&logo=mathworks&logoColor=white)](https://www.mathworks.com/products/matlab.html)
[![Statistics](https://img.shields.io/badge/Statistics-FF6F00?style=for-the-badge&logo=google-analytics&logoColor=white)](https://octave.org/doc/v4.2.2/Statistics.html)

</div>

## 📝 Table of Contents

- [Overview](#overview)
- [Key Features](#key-features)
- [Data Analysis Components](#data-analysis-components)
- [Visualizations](#visualizations)
- [Statistical Measures](#statistical-measures)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [Data Structure](#data-structure)
- [Output Examples](#output-examples)
- [Municipalities Analyzed](#municipalities-analyzed)
- [Contributing](#contributing)
- [Author](#author)
- [License](#license)

## 🎯 Overview

This project presents a **comprehensive statistical analysis** of urban mobility patterns in the Porto Metropolitan Area, Portugal. Using data collected from 7,109 observations, the study examines travel behavior, transport mode preferences, distance-time relationships, and geographic mobility flows between municipalities.

The analysis employs various statistical visualization techniques and descriptive statistics to extract meaningful insights about:
- **Demographics**: Age distribution of travelers
- **Transport Modes**: Bus, Car, Train, Metro, Walking, TVDE, E-scooter
- **Travel Patterns**: Professional vs Leisure trips
- **Geographic Distribution**: Inter-municipality mobility flows
- **Temporal Analysis**: Weekday vs Weekend patterns

## ✨ Key Features

### 📊 Statistical Analysis
- **Descriptive Statistics**: Mean, median, standard deviation, variance, quartiles
- **Comparative Analysis**: Boxplots comparing different categories
- **Distribution Analysis**: Histograms and bar charts
- **Correlation Studies**: Distance vs time relationships
- **Geographic Analysis**: Mobility flow mapping between municipalities

### 📈 Visualization Techniques
- **Boxplots**: Age, distance, travel time distributions
- **Histograms**: Transport mode frequency
- **Bar Charts**: Geographic distribution
- **Scatter Plots**: Distance-time correlations
- **Flow Diagrams**: Inter-municipality mobility patterns

### 🎉 Data-Driven Insights
- Age demographics of travelers
- Most popular transport modes
- Average travel distances and times
- Peak mobility routes between cities
- Workday vs leisure travel patterns

## 🗺️ Data Analysis Components

### 1. Demographic Analysis
- **Age Distribution**: Analysis of 7,109 individuals
- **Statistical Measures**: Mean age, standard deviation
- **Visualization**: Boxplot showing age distribution

### 2. Transport Mode Analysis
Analysis of 7 transport modes:
- 🚌 **Bus (Autocarro)**
- 🚗 **Car (Automóvel)**
- 🚆 **Train (Comboio)**
- 🚇 **Metro**
- 🚶 **Walking (Pé)**
- 🚕 **TVDE (Ride-sharing)**
- 🛴 **E-scooter (Trotinete)**

### 3. Distance vs Travel Type
- Comparison between:
  - **Professional trips**: Work-related travel
  - **Leisure trips**: Personal/recreational travel
- Statistical comparison using boxplots

### 4. Age vs Transport Mode
Cross-analysis examining:
- Age distribution per transport mode
- Popular modes by age group
- Demographic preferences

### 5. Geographic Mobility Flow
Analysis of mobility between 14+ municipalities:
- Departure points
- Arrival destinations
- Flow intensity mapping
- Inter-city connectivity

### 6. Distance-Time Correlation
- Overall distance vs time analysis
- Mode-specific correlations:
  - Car travel patterns
  - Bus travel patterns
  - Walking patterns

### 7. Temporal Analysis
- **Workday vs Non-workday**: Distance comparison
- **Age distribution**: By day type
- Travel pattern variations

## 📊 Statistical Measures

The script calculates comprehensive descriptive statistics for travel duration:

- **Mean (Média)**: Average travel time
- **Standard Deviation (Desvio Padrão)**: Time variability
- **Variance (Variância)**: Spread measure
- **Median (Mediana)**: Middle value
- **Quartiles (Q1, Q3)**: 25th and 75th percentiles
- **IQR (Interquartile Range)**: Q3 - Q1
- **Range (Amplitude)**: Max - Min
- **Maximum/Minimum Values**: Extremes

## 📦 Requirements

### Software
- **GNU Octave** (v4.0+) or **MATLAB** (R2015a+)

### Required Packages/Toolboxes
```octave
pkg load statistics
pkg load io
```

### Data Requirements
- Excel file: `GrupoG01amostra.xlsx`
- Sample size: 7,109 observations
- Data columns:
  - Column 1: Observation ID
  - Column 4: Trip type (Leisure/Professional)
  - Column 7: Departure municipality
  - Column 8: Arrival municipality
  - Column 9: Start time
  - Column 10: End time
  - Column 11: Distance traveled
  - Column 12: Transport mode
  - Column 13: Age
  - Column 3: Workday indicator

## 💻 Installation

### 1. Install GNU Octave

**Windows:**
```bash
# Download from: https://www.gnu.org/software/octave/download.html
```

**macOS:**
```bash
brew install octave
```

**Linux (Ubuntu/Debian):**
```bash
sudo apt-get install octave
```

### 2. Install Required Packages

```octave
pkg install -forge io
pkg install -forge statistics
```

### 3. Clone the Repository

```bash
git clone https://github.com/Narva35/Urban-Mobility-Statistical-Analysis.git
cd Urban-Mobility-Statistical-Analysis
```

### 4. Prepare Data

- Place your `GrupoG01amostra.xlsx` file in the project directory
- Ensure data follows the required column structure

## 🚀 Usage

### Running the Analysis

1. **Start Octave/MATLAB**:
   ```bash
   octave
   ```

2. **Navigate to project directory**:
   ```octave
   cd path/to/Urban-Mobility-Statistical-Analysis
   ```

3. **Load required packages**:
   ```octave
   pkg load statistics
   pkg load io
   ```

4. **Run the analysis script**:
   ```octave
   trabalho
   ```

### Output

The script will generate:
- **15+ figures** with various visualizations
- **Statistical summaries** in the console
- **Formatted time values** (HH:MM format)

### Figures Generated

1. **Figure 1**: Age distribution boxplot
2. **Figure 2**: Transport mode histogram
3. **Figure 3**: Distance by trip type
4. **Figure 4**: Age by transport mode
5. **Figure 5**: Mobility flow scatter plot
6. **Figure 6**: Distance vs time (overall)
7. **Figure 7**: Distance vs time (car)
8. **Figure 8**: Distance vs time (bus)
9. **Figure 9**: Distance vs time (walking)
10. **Figure 10**: Transport mode vs distance
11. **Figure 11**: Age by departure municipality
12. **Figure 12**: Distance by age (overall)
13. **Figure 13**: Distance by age groups (<30, 30-60, 60-90)
14. **Figure 14**: Travel time boxplot
15. **Figure 15**: Distance by day type
16. **Figure 16**: Age by day type

## 📊 Data Structure

### Excel File Format (`GrupoG01amostra.xlsx`)

| Column | Data Type | Description |
|--------|-----------|-------------|
| A (1) | Integer | Observation ID |
| B (3) | Text | Workday indicator ("Sim"/"No") |
| B (4) | Text | Trip type ("Lazer"/"Profissional") |
| B (7) | Text | Departure municipality |
| B (8) | Text | Arrival municipality |
| A (9) | Time | Start time |
| A (10) | Time | End time |
| A (11) | Float | Distance (km) |
| B (12) | Text | Transport mode |
| A (13) | Integer | Age |

### Sample Size
- **Total observations**: 7,109
- **Date range**: Rows 7-109 (103 observations shown in code)

## 🏛️ Municipalities Analyzed

### Departure Points (14 municipalities)
1. Paos de Ferreira (PF)
2. Vila Nova de Gaia (VG)
3. Porto (P)
4. Guimarães (G)
5. Castelo de Paiva (CP)
6. Maia (M)
7. Valongo (V)
8. Penafiel (Pe)
9. Aveiro (A)
10. Cinfães (C)
11. Matosinhos (Mat)
12. Braga (B)
13. Póvoa de Varzim (PV)
14. Gondomar (G)

### Arrival Destinations (19 municipalities)
Includes all departure points plus:
- Santo Tirso (ST)
- Vila do Conde (VC)
- Marco de Canavezes (MC)
- Paredes (Par)
- Fafe (F)
- Vila Nova de Famalicão (Fama)
- Oliveira de Azemeis (OA)
- Canedo (Can)

## 📸 Output Examples

### Statistical Output
```
Mean Age: XX.XX years
Standard Deviation: XX.XX years

Travel Time Statistics:
Mean: HH:MM
Median: HH:MM
Standard Deviation: HH:MM
Q1: HH:MM
Q3: HH:MM
IQR: HH:MM
```

### Visualizations
- Clean, professional plots with proper labels
- Portuguese language labels for local context
- Custom axis formatting
- Grid lines for readability

## 🔧 Code Structure

The main script (`trabalho.m`) is organized into sections:

1. **Data Loading**: Import from Excel
2. **Demographic Analysis**: Age statistics and visualization
3. **Transport Mode Analysis**: Frequency distribution
4. **Distance-Time Analysis**: Multiple correlation studies
5. **Geographic Analysis**: Municipality flow mapping
6. **Temporal Analysis**: Workday vs leisure patterns
7. **Statistical Measures**: Comprehensive descriptive statistics

## 🤝 Contributing

Contributions are welcome! To contribute:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/NewAnalysis`)
3. Commit your changes (`git commit -m 'Add new statistical analysis'`)
4. Push to the branch (`git push origin feature/NewAnalysis`)
5. Open a Pull Request

### Areas for Improvement
- Add machine learning predictions
- Implement interactive visualizations
- Export results to PDF reports
- Add seasonal analysis
- Include weather correlation
- Develop web dashboard

## 👤 Author

**Ekumby Travessa**
- GitHub: [@Narva35](https://github.com/Narva35)

## 📝 License

This project is open source and available for educational and research purposes.

## ⭐ Show Your Support

If you found this analysis helpful, please give it a ⭐️!

---

<div align="center">

**Built with 📊 using Octave/MATLAB for Statistical Analysis**

*Understanding urban mobility patterns through data science*

</div>
