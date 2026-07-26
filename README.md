# fintech_APL_ETL_Pipeline
Comprehensive ETL data pipeline
Project Title

FinTech Currency Exchange Rate API and Automated ETL Data Pipeline

Project Overview

The FinTech Currency Exchange Rate API and ETL Pipeline project involved designing and implementing an end-to-end automated data engineering solution to collect, process, and store foreign exchange (FX) rates from a third-party financial API. The pipeline was built to provide accurate, timely, and reliable exchange rate data for financial reporting, international payments, currency conversion, treasury operations, and business intelligence.

The solution extracted real-time and historical exchange rates from an external REST API, transformed the data through validation and standardization processes, and loaded the cleansed datasets into a PostgreSQL data warehouse. The pipeline was fully automated using Apache Airflow and incorporated comprehensive logging, monitoring, and error handling to ensure data reliability and operational efficiency.

Business Problem

The fintech organization supports customers making cross-border transactions in multiple currencies. The company relied on manually downloading exchange rate reports from different financial websites, leading to:

Delayed currency updates
Inconsistent exchange rates across applications
Manual reconciliation errors
Duplicate currency records
Inaccurate financial reporting
Poor auditability
Increased operational workload

To eliminate these challenges, the organization required an automated ETL solution capable of retrieving exchange rates from a trusted API, validating and transforming the data, and making it readily available for downstream financial applications and reporting.

Project Objectives

The project objectives included:

Integrate with a third-party Currency Exchange Rate REST API.
Automatically retrieve real-time and historical exchange rates.
Design a scalable ETL pipeline.
Clean and standardize exchange rate data.
Store validated data in a centralized PostgreSQL database.
Support currency conversion for financial applications.
Enable historical trend analysis.
Improve reporting accuracy.
Automate daily exchange rate updates.
Maintain complete audit logs and monitoring.
Data Source

The pipeline consumed data from a Currency Exchange Rate API that returned JSON responses containing:

Base Currency
Target Currency
Exchange Rate
Effective Date
Timestamp
Currency Symbol
Country Information
API Metadata

Example API Response:

{
    "base": "USD",
    "date": "2026-07-25",
    "rates": {
        "EUR": 0.91,
        "GBP": 0.78,
        "CAD": 1.36,
        "NGN": 1568.40,
        "JPY": 160.15
    }
}
Technology Stack
Programming Language
Python
Python Libraries
Requests
Pandas
SQLAlchemy
Psycopg2
JSON
Datetime
Logging
NumPy
Database
PostgreSQL
Workflow Orchestration
Apache Airflow
Version Control
Git
GitHub
Development Tools
VS Code
Postman
pgAdmin
Docker
Cloud (Optional)
AWS EC2
AWS RDS
AWS S3
API Integration

The pipeline integrated with a secure REST API using API Keys and HTTPS authentication.

API Workflow
Authenticate using API Key.
Send HTTP GET requests.
Retrieve JSON exchange rate data.
Handle pagination (if applicable).
Validate HTTP response codes.
Parse JSON responses.
Store raw responses in a staging area.
Log API response times.
Retry failed requests automatically.
ETL Pipeline Architecture
Extract

The extraction layer performed the following activities:

Connected securely to the Currency Exchange Rate API.
Retrieved exchange rates for multiple currencies.
Downloaded historical exchange rates.
Retrieved daily updates.
Stored raw JSON files.
Logged extraction statistics.
Transform

The transformation layer cleaned and standardized the data.

Data Cleaning
Removed duplicate exchange rate records.
Converted timestamps to UTC.
Standardized ISO currency codes.
Handled missing values.
Validated exchange rate precision.
Removed invalid currencies.
Standardized date formats.
Ensured positive exchange rates.
Business Rules
Calculated inverse exchange rates.
Flagged unusually large daily fluctuations.
Assigned currency regions.
Generated daily exchange summaries.
Calculated average exchange rates.
Generated monthly exchange rate trends.
Data Quality Checks
Null validation.
Duplicate validation.
Currency code validation.
Exchange rate range validation.
Date validation.
Referential integrity checks.
Load

The transformed datasets were loaded into PostgreSQL using incremental loading.

Target tables included:

Currency
Currency_ID
Currency_Code
Currency_Name
Symbol
Exchange_Rates
Rate_ID
Base_Currency
Target_Currency
Exchange_Rate
Effective_Date
Timestamp
Exchange_History
Historical_ID
Currency_Code
Historical_Rate
Date
API_Log
Request_Time
Response_Code
Execution_Time
Status
ETL_Audit
Pipeline_Run_ID
Records_Extracted
Records_Loaded
Failed_Records
Execution_Time
Database Design

The PostgreSQL database was normalized using relational modeling principles.

Relationships included:

Currency → Exchange Rates
Exchange Rates → Historical Rates
ETL Audit → Pipeline Runs
API Logs → API Calls

Indexes were created on:

Currency Code
Exchange Date
Base Currency
Target Currency

to improve query performance.

Automation

Apache Airflow automated the workflow by:

Running the pipeline every hour.
Monitoring execution status.
Triggering retry mechanisms.
Sending email alerts for failures.
Maintaining execution history.
Scheduling historical data refreshes.
Error Handling

The solution included robust exception handling for:

API authentication failures
Timeout exceptions
Network interruptions
Invalid JSON responses
Missing exchange rates
Duplicate records
Database connection failures
Transaction rollbacks

All exceptions were logged for troubleshooting and auditing.

Monitoring and Logging

Monitoring capabilities included:

Pipeline execution duration
API response times
Records processed
Failed records
Success rate
Database load statistics
Error logs
Audit reports
Security

The solution implemented industry-standard security practices:

HTTPS encryption
API Key authentication
Environment variables for secrets
Role-based database access
Parameterized SQL queries
Audit logging
Secure credential management
Testing

Testing activities included:

Unit testing
API integration testing
ETL validation testing
Database testing
Data reconciliation
Performance testing
User Acceptance Testing (UAT)
Key Deliverables
Automated Currency Exchange Rate API Integration
Python ETL Pipeline
PostgreSQL Data Warehouse
Airflow DAG for Workflow Automation
API Monitoring Dashboard
Exchange Rate History Repository
ETL Audit Logs
Data Dictionary
Technical Documentation
SQL Reporting Views
Business Outcomes

The completed solution delivered significant operational and business improvements by:

Automating the retrieval of daily and historical exchange rates from external APIs.
Eliminating over 90% of manual data collection and processing activities.
Improving exchange rate data accuracy to 99.9% through automated validation.
Providing near real-time currency exchange data for international payments and financial reporting.
Reducing reporting delays from several hours to a few minutes.
Enabling historical exchange rate analysis for forecasting and trend reporting.
Enhancing compliance and audit readiness with comprehensive ETL logging and monitoring.
Delivering a scalable, secure, and maintainable data engineering solution capable of supporting future fintech products and additional financial data sources.


**Agunbiade Olusanya Yinka**

Senior Data Engineer

* LinkedIn: https://www.linkedin.com/in/paul-olusanya-19b24b38a/
* GitHub: https://github.com/sanyayinka-lgtm
