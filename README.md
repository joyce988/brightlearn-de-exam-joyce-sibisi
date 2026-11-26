# <strong>BrightLearn Store Data Warehouse Project<strong>
# 1. Project Overview

BrightLearn is a South African retail business with five branches situated in Sandton, Cape Town, Umhlanga, Pretoria, and Gqeberha. The company offers products across five categories and operates a three-level customer loyalty programme consisting of Bronze, Silver, and Gold memberships. Each branch uses an individual Point-of-Sale (POS) system to capture customer transactions.

# 2. Business Problem

BrightLearn's retail data was initially maintained in a single flat file containing transaction, customer, product, and store information. However, the dataset had structural inconsistencies, formatting problems, and data quality issues. These challenges made it difficult for the Business Intelligence team to produce accurate reports and generate useful business insights. Therefore, a structured data warehouse was required to improve reporting and support decision-making in sales, inventory, customer retention, and store performance.

# 3. Tools and Technologies

SQL Server Management Studio (SSMS) is used for database management, SQL development, and analytical queries. 
SQL Server Integration Services (SSIS) supports data cleaning, transformation, and ETL execution.
GitHub is used for version control and project management.

# 4. Project Architecture

The solution follows a three-layer architecture that processes data from the original CSV file through staging, cleaning, and data warehouse layers. Raw data is first stored in the staging layer, where quality issues are identified and corrected. The cleaned data is then organised into six dimension tables and one fact table within the data warehouse to support analytical reporting.

# 5. ETL Process

The ETL pipeline consists of three main stages. Firstly, raw CSV records are imported into staging tables. Secondly, the data undergoes cleaning and transformation before being stored in standardised tables within the staging database. Finally, the processed data is loaded into the data warehouse, where it is structured for analytical querying and reporting.

# 6. Data Quality Assessment

The initial assessment identified inconsistent date formats, negative transaction amounts, incorrect data types, missing customer details, and inconsistent text casing. These issues were addressed during the cleaning and transformation stages. Other fields, such as payment methods, discounts, product information, store details, and supplier records, were found to be consistent.

# 7. Business Recommendations

The analytical results support several improvements, including prioritising high-performing products, monitoring stock levels, and improving inventory replenishment. BrightLearn should also strengthen customer retention through targeted promotions, reward valuable loyalty members, compare performance across branches, and regularly monitor KPIs such as revenue, monthly sales growth, average transaction value, and product performance.

# 8. Conclusion

The BrightLearn Store project successfully demonstrates how a structured data warehouse can improve data quality, centralise retail information, and provide a reliable foundation for business intelligence, reporting, and informed management decisions.
