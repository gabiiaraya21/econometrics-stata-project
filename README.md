# Econometrics Project - Household Income and Consumption in Chile
This project analyzes the causal effect of total household income on household consumption in Chile, considering differences according to the number of employed household members. 
The empirical analysis was conducted in **Stata** using data from 2024 Household Financial Survey (Encuesta Financiera de Hogares, EFH) provided by the Central Bank of Chile.
## Research question 
*What is the causal effect of total household income on houselhold consumption in Chile, according to the number of employed household members?*
Households are divided into two groups:
- 0 - 2 employed household members
- 3 - 6 employed household members
## Data
The analysis uses cross-sectional data from the 2024 Household Financial Survey (EFH) conducted by the Central Bank of Chile. The final sample contains 93,451 observations.
Household consumption was constructured using expenditures on non-durable goods and services. Both household consumption and total household income were transformed into natural logarithms, allowing the main coefficients to be interpreted as elasticities.
## Methodology
The empirical strategy includes:
- Data cleaning and variable construction
- Descriptive statistics
- Multiple Linear Regression using Ordinary Least Squares (OLS)
- Evaluation of OLS assumptions
- Robust standard errors to account for heteroskedasticity
- Instrumental Variables (IV)
- Two-Stage Least Squares (2SLS)
- Interaction between household income and the number of employed household members

To address potential endogeneity in household income, the analysis uses:
- **Years of education** as an instrument for household income
- **Education x employment-group interaction** as an instrument for the interaction between income and the employment group

The models also include demographic, financial, household and geographic control variables
## Main results
The OLS estimates show a positive relationship between household income and consumption. After addressing potential endogeneity using IV/2SLS, the estimated effects are larger. According to the 2SLS estimates:
- For households with 3-6 employed members, a 1% increase in total household income is associated with an estimated 0.66% increase in household consumption, holding other variables constant
- For households with 0-2 employed members, a 1% increase in total household income is associated with an estimated 0.56% increase in household consumption, holding other variables constant

The results suggest that household consumption increases less than proportionally with income and that the estimated effect differs according to the employment composition of the household
## Files
- analysis.do - Stata code used for data preparation, variable construction and econometric estimation
- report.pdf - full research report containig the theoretical framework, methodology, econometric results, conclusions and appendices

## Tools and techniques
- Stata
- Econometric analysis
- Ordinary Least Squares (OLS)
- Instrumental Variables (IV)
- Two-Stage Least Squares (2SLS)
- Robust standard errors
- Interaction terms
- Hypothesis testing
- Model diagnostics

## Data source
Banco Central de Chile - Encuesta Financiera de Hogares (EFH) 2024

The original dataset is not included in this repository. Please refer to the Central Bank of Chile for access to the source data

## Language
The full report is written in **Spanish**, while this README is provided in English for portfolio purposes

## Author
Gabriela Araya Briones

Econometric analysis, Stata implementation and report development

Universidad de Valparaíso - Escuela de Ingeniería Comercial
