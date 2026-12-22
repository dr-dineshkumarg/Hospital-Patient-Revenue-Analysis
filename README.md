# Hospital Patient & Revenue Analysis

## Project Overview
A healthcare data analytics project using MySQL to analyze hospital operations, patient admissions, department revenue, doctor workload, treatment costs, and appointment cancellations.

## Business Objectives
- Identify departments with the highest patient volume.
- Analyze monthly patient admissions.
- Identify patients with repeat hospital visits.
- Calculate department-wise revenue.
- Identify doctors handling the highest number of admissions.
- Analyze average treatment costs.
- Evaluate appointment cancellation patterns.

## Tools & Technologies
- MySQL
- SQL
- MySQL Workbench
- CSV datasets

## Database Structure

The project contains seven relational tables:

| Table | Records |
|---|---:|
| departments | 12 |
| doctors | 150 |
| patients | 10,000 |
| appointments | 30,000 |
| admissions | 12,000 |
| treatments | 24,000 |
| billing | 12,000 |

**Total records: 88,162**

## SQL Skills Demonstrated
- SELECT, WHERE, ORDER BY and LIMIT
- GROUP BY and HAVING
- Aggregate functions
- INNER JOIN operations
- Subqueries and DISTINCT
- CASE statements
- Date and time functions
- Business KPI calculations

## Key Findings

| KPI | Result |
|---|---:|
| Highest revenue department | Gynecology |
| Highest department revenue | 62.02 million |
| Highest patient volume by department | 1,532 |
| Total admissions in 2025 | 12,000 |
| Repeat-patient rate | 47.89% |
| Highest doctor admissions | 105 |
| Highest average treatment cost | 4,686.49 |
| Appointment cancellation rate | 16.01% |

*Currency is unspecified in the dataset; monetary values are reported in dataset currency units.*

## Business Recommendations
- Monitor department performance and resource utilization.
- Improve follow-up care for repeat patients.
- Monitor doctor workloads.
- Investigate appointment cancellations.
- Review treatment costs and resource allocation.

## Project Deliverables
- MySQL database and tables
- SQL analysis script
- Business insights report
- Project documentation

## Conclusion
This project demonstrates practical SQL-based healthcare analytics and the ability to convert hospital operational data into meaningful business insights.
