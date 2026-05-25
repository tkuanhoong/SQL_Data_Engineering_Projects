/*
 Question: What are the most in-demand skills for data engineers?
 - Join job postings to inner join table similar to query 2
 - Identify the top 10 in-demand skills for data engineers
 - Focus on remote job postings
 - Why? Retrieves the top 10 skills with the highest demand in the remote job market,
 providing insights into the most valuable skills for data engineers seeking remote work
 */

SELECT sd.skills,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
    INNER JOIN skills_job_dim AS sjd ON jpf.job_id = sjd.job_id
    INNER JOIN skills_dim AS sd ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
GROUP BY sd.skills
ORDER BY demand_count DESC
LIMIT 10;

/*
 Analysis — top skills for remote Data Engineers:
 - Leading technical skills: SQL and Python dominate, each appearing in roughly 29k remote listings.
 - Cloud expertise: AWS (~18k) and Azure (~14k) are the primary cloud platforms requested.
 - Big data and orchestration: Spark (~12.8k) is a top big-data tool; Airflow (~10k) is a commonly listed orchestration tool.
 - Modern data stack: Snowflake (~8.6k) and Databricks (~8.2k) show strong demand for data warehousing and analytics platforms.
 - Other notable skills: Java (~7.3k) and GCP (~6.4k) round out the top 10.
 
 Concise insights:
 - Core: Master SQL and Python for remote data-engineering roles.
 - Cloud and big-data tooling are essential: prioritize AWS/Azure, Spark, and orchestration tools like Airflow.
 - Familiarity with Snowflake and Databricks increases competitiveness.
 
 ┌────────────┬──────────────┐
 │   skills   │ demand_count │
 │  varchar   │    int64     │
 ├────────────┼──────────────┤
 │ sql        │        29221 │
 │ python     │        28776 │
 │ aws        │        17823 │
 │ azure      │        14143 │
 │ spark      │        12799 │
 │ airflow    │         9996 │
 │ snowflake  │         8639 │
 │ databricks │         8183 │
 │ java       │         7267 │
 │ gcp        │         6446 │
 └────────────┴──────────────┘
 10 rows         2 columns
 */