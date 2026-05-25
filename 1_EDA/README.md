# Exploratory Data Analysis w/ SQL: Job Market Analytics

![Project 1 Overview](../resources/images/1_1_Project1_EDA.png)

A SQL project analyzing the data engineer job market using real world job posting data. It demonstrates my ability **to write production-quality analytical SQL, design efficient queries, and turn business questions into data-driven insights**.

## 🧾 Executive Summary (For Hiring Managers)

- ✅ **Project scope:** Developed 3 SQL analytical queries to explore key insights in the data engineering job market  
- ✅ **Data modeling:** Performed multi-table joins across fact and dimension tables to extract meaningful insights  
- ✅ **Analytics approach:** Applied aggregation, filtering, and sorting to analyze skill demand, salary levels, and overall value  
- ✅ **Key outcome:** Delivered actionable insights into in-demand technologies, cloud adoption trends, and compensation patterns  

If you only have a minute, review these:

1. [`01_top_demanded_skills.sql`](./01_top_demanded_skills.sql) – analyzes skill demand using multi-table joins  
2. [`02_top_paying_skills.sql`](./02_top_paying_skills.sql) – evaluates salary trends using aggregation  
3. [`03_optimal_skills.sql`](./03_optimal_skills.sql) – combines demand and salary into a single optimization metric  

---

## 🧩 Problem & Context

Data analysts often seek to answer questions such as:

- 🎯 **Most in-demand skills:** Which technical skills are most frequently required for data engineering roles?  
- 💰 **Highest-paying skills:** Which skills are associated with the highest compensation?  
- ⚖️ **Best trade-off:** Which skills provide the strongest balance between demand and salary?  

This project analyzes a **star schema data warehouse**, consisting of:

![Data Warehouse Schema](../resources/images/1_2_Data_Warehouse.png)

- **Fact Table:** `job_postings_fact` – central table containing job details such as title, location, salary, and date  
- **Dimension Tables:**  
  - `company_dim` – company metadata linked to job postings  
  - `skills_dim` – reference table of technical skills and categories  
- **Bridge Table:** `skills_job_dim` – resolves the many-to-many relationship between jobs and skills  

By querying across these related tables, this project uncovers patterns in skill demand, salary distribution, and optimal skill combinations for data engineering roles.  

---

## 🧰 Tech Stack

- 🐤 **Query Engine:** DuckDB for fast OLAP-style analytics  
- 🧮 **Language:** SQL (ANSI-standard analytical queries)  
- 📊 **Data Model:** Star schema with fact, dimension, and bridge tables  
- 🛠️ **Development Tools:** VS Code for SQL development and DuckDB CLI for execution  
- 📦 **Version Control:** Git and GitHub for tracking SQL scripts  

---

## 📂 Repository Structure

```text
1_EDA/
├── 01_top_demanded_skills.sql    # Demand analysis query
├── 02_top_paying_skills.sql      # Salary analysis query
├── 03_optimal_skills.sql         # Combined demand/salary optimization
└── README.md                     # You are here
```
---

## 🏗 Analysis Overview

### Query Structure

1. **[Top Demanded Skills](./01_top_demanded_skills.sql)** – Identifies the 10 most in-demand skills for remote data engineer positions
2. **[Top Paying Skills](./02_top_paying_skills.sql)** – Highlights the 25 highest-paying skills based on salary and demand metrics
3. **[Optimal Skills](./03_optimal_skills.sql)** – Computes an optimal score using log-transformed demand and median salary to identify the most valuable skills to learn

### Key Insights

- 🧠 Core languages: SQL and Python dominate the job market with ~29,000 postings each
- ☁️ Cloud platforms: AWS and Azure are essential for modern data engineering roles 
- 🧱 Infra & tooling: Kubernetes, Docker, and Terraform are associated with higher salaries
- 🔥 Big data tools: Apache Spark show strong demand and competitive compensation

---

## 💻 SQL Skills Demonstrated

### Query Design & Optimization

- **Complex Joins**: Multi-table `INNER JOIN` operations across `job_postings_fact`, `skills_job_dim`, and `skills_dim`
- **Aggregations**: `COUNT()`, `MEDIAN()`, `ROUND()` for statistical analysis
- **Filtering**: Boolean logic with `WHERE` clauses and multiple conditions (`job_title_short`, `job_work_from_home`, `salary_year_avg IS NOT NULL`)
- **Sorting & Limiting**: `ORDER BY` with `DESC` and `LIMIT` for top-N analysis

### Data Analysis Techniques

- **Grouping**: `GROUP BY` for categorical analysis by skill
- **Mathematical Functions**: `LN()` for natural logarithm transformation to normalize demand metrics
- **Calculated Metrics**: Derived optimal score combining log-transformed demand with median salary
- **HAVING Clause**: Filtering aggregated results (skills with >= 100 postings)
- **NULL Handling**: Proper filtering of incomplete records (`salary_year_avg IS NOT NULL`)