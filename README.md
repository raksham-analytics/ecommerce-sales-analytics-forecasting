# AI-Powered E-Commerce Sales Analytics & Forecasting

## Overview
Analysis of 10,933 synthetic e-commerce orders (Jan 2023 - Dec 2025)
using MySQL and Python, with a 6-month sales forecast.

## Tools
MySQL, Python (pandas, matplotlib, statsmodels), Jupyter Notebook

## Steps
1. Loaded orders data into MySQL and converted order_date to DATE
2. Category-wise sales and profit analysis using SQL
3. Month-wise sales trend (36 months)
4. Holt-Winters forecast for Jan-Jun 2026

## Key Findings
- Electronics contributes ~42% of total sales
- Profit margin is ~28% across all categories
- Sales peak around December and dip in Aug-Sep

## Forecast Result
MAPE: 10.1% on a 6-month holdout test

## Note
The dataset is synthetic (generated), used for learning purposes.

## How to run
Open sales_forecast.ipynb and run all cells.
