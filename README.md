# E-Commerce Sale Performance and Customer Behaviour

## Overview
This project analyzes orders, sales, refunds, and website activity for four products over a four-year period. Microsoft Excel was used to prepare data and SQL was used to analyze the data, and Power BI was used to build an interactive dashboard.

## Project objectives
- Compare revenue and units sold across products
- Review order and refund trends over time
- Examine website sessions and conversion rate
- Present key metrics in an interactive dashboard

## Tools
- PostgreSQL: [SQL platform]
- Microsoft Excel: preparation of data
- Power BI: dashboard and visual analysis

## Repository contents
- `sql/` — SQL queries for data checks and analysis
- `powerbi/` — Power BI report file
- `png` — dashboard preview images
- `docs/` — analytical report and log(data cleaning changes)
  

## Key findings
-The Original Mr. Fuzzy is the only product that was being produced in the factory in 2012 and throughout the years it generated the most total revenue of $1.21m which makes up 62.4% of the total revenue of all the products
- Revenue peaked in November 2014 then started declining afterwards
- Throughout the years, revenue peaked in November and December except for the year 2015, it peaked in January 
- The conversion rate is 6.8%  which is impressive
-   Most website sessions were done in the gsearch referer with the total orders totalling 21k and generating $1.28m in revenue
-The website sessions totalled 473k and 69.2% of them were taken using a desktop device

## Dashboard
Open `maven_fuzzy_factory.pbix` in Power BI Desktop.  
![Dashboard preview](e-commerce.png)

## Data notes
The analysis covers 2012 to 2015.  
Currency is reported in USD($).  
Datasets were provided through links in the requirements document
## Limitations
•	Website sessions that cannot be directly linked to completed orders.
•	There is a total of 83322 NULL values in the website sessions http referrer
•	The dataset is only limited to 4 products 


## How to use
1. Open the SQL files in `sql/` to review the analysis.
2. Open the `maven_fuzzy_factory.pbix` file in Power BI Desktop to explore the dashboard.
3. Use the report filters to compare years and products.

## Author
Sentle Nicolas Leeu
