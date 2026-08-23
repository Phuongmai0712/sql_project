/*
Question 4:
Which skills are shared by Data Analyst and Data Engineer roles,
and which skills distinguish the two paths?
- Measure how often each skill appears in Irish DA and DE postings.
- Compare skill prevalence using percentage-point differences.
- Identify shared foundations and skills associated more strongly with each role.
*/
WITH role_totals AS (
    SELECT
        job_title_short,
        COUNT(DISTINCT job_id) AS total_jobs
    FROM job_postings_fact
    WHERE job_country = 'Ireland'
      AND job_title_short LIKE 'Data%'
    GROUP BY job_title_short
),

skill_counts AS (
    SELECT
        f.job_title_short,
        s.skills,
        COUNT(DISTINCT f.job_id) AS jobs_with_skill
    FROM job_postings_fact f
    JOIN skills_job_dim sj
        ON f.job_id = sj.job_id
    JOIN skills_dim s
        ON sj.skill_id = s.skill_id
    WHERE f.job_country = 'Ireland'
      AND f.job_title_short LIKE 'Data%'
    GROUP BY
        f.job_title_short,
        s.skills
),

skill_rates AS (
    SELECT
        sc.job_title_short,
        sc.skills,
        sc.jobs_with_skill,
        ROUND(100.0 * sc.jobs_with_skill / rt.total_jobs, 1) AS skill_pct
    FROM skill_counts sc
    JOIN role_totals rt
        ON sc.job_title_short = rt.job_title_short
),

skill_matrix AS (
    SELECT
        skills,

        COALESCE(MAX(CASE
            WHEN job_title_short = 'Data Analyst'
            THEN skill_pct END), 0) AS data_analyst_pct,

        COALESCE(MAX(CASE
            WHEN job_title_short = 'Data Engineer'
            THEN skill_pct END), 0) AS data_engineer_pct,

        COALESCE(MAX(CASE
            WHEN job_title_short = 'Data Scientist'
            THEN skill_pct END), 0) AS data_scientist_pct

    FROM skill_rates
    GROUP BY skills
)

SELECT
    *,
    data_engineer_pct - data_analyst_pct AS de_minus_da_pp,
    CASE
      WHEN data_engineer_pct - data_analyst_pct >= 5 THEN 'DE-leaning'
      WHEN data_engineer_pct - data_analyst_pct <= -5 THEN 'DA-leaning'
      ELSE 'Shared'
    END AS skill_profile
FROM skill_matrix
WHERE GREATEST(
    data_analyst_pct,
    data_engineer_pct,
    data_scientist_pct
) >= 3

ORDER BY GREATEST(
    data_analyst_pct,
    data_engineer_pct,
    data_scientist_pct
) DESC;

/*
[
  {
    "skills": "sql",
    "data_analyst_pct": "44.4",
    "data_engineer_pct": "53.4",
    "data_scientist_pct": "45.9",
    "de_minus_da_pp": "9.0"
  },
  {
    "skills": "python",
    "data_analyst_pct": "24.9",
    "data_engineer_pct": "49.7",
    "data_scientist_pct": "52.8",
    "de_minus_da_pp": "24.8"
  },
  {
    "skills": "aws",
    "data_analyst_pct": "4.5",
    "data_engineer_pct": "36.2",
    "data_scientist_pct": "13.7",
    "de_minus_da_pp": "31.7"
  },
  {
    "skills": "excel",
    "data_analyst_pct": "33.2",
    "data_engineer_pct": "4.6",
    "data_scientist_pct": "11.1",
    "de_minus_da_pp": "-28.6"
  },
  {
    "skills": "r",
    "data_analyst_pct": "15.0",
    "data_engineer_pct": "7.5",
    "data_scientist_pct": "30.3",
    "de_minus_da_pp": "-7.5"
  },
  {
    "skills": "azure",
    "data_analyst_pct": "8.3",
    "data_engineer_pct": "29.5",
    "data_scientist_pct": "10.1",
    "de_minus_da_pp": "21.2"
  },
  {
    "skills": "tableau",
    "data_analyst_pct": "24.9",
    "data_engineer_pct": "10.9",
    "data_scientist_pct": "19.8",
    "de_minus_da_pp": "-14.0"
  },
  {
    "skills": "power bi",
    "data_analyst_pct": "21.3",
    "data_engineer_pct": "11.4",
    "data_scientist_pct": "11.8",
    "de_minus_da_pp": "-9.9"
  },
  {
    "skills": "spark",
    "data_analyst_pct": "1.8",
    "data_engineer_pct": "20.6",
    "data_scientist_pct": "8.3",
    "de_minus_da_pp": "18.8"
  },
  {
    "skills": "java",
    "data_analyst_pct": "1.5",
    "data_engineer_pct": "17.4",
    "data_scientist_pct": "4.2",
    "de_minus_da_pp": "15.9"
  },
  {
    "skills": "snowflake",
    "data_analyst_pct": "2.6",
    "data_engineer_pct": "15.0",
    "data_scientist_pct": "5.3",
    "de_minus_da_pp": "12.4"
  },
  {
    "skills": "hadoop",
    "data_analyst_pct": "2.1",
    "data_engineer_pct": "12.7",
    "data_scientist_pct": "9.1",
    "de_minus_da_pp": "10.6"
  },
  {
    "skills": "oracle",
    "data_analyst_pct": "3.6",
    "data_engineer_pct": "12.7",
    "data_scientist_pct": "4.4",
    "de_minus_da_pp": "9.1"
  },
  {
    "skills": "scala",
    "data_analyst_pct": "0.4",
    "data_engineer_pct": "11.7",
    "data_scientist_pct": "4.1",
    "de_minus_da_pp": "11.3"
  },
  {
    "skills": "sql server",
    "data_analyst_pct": "5.2",
    "data_engineer_pct": "11.4",
    "data_scientist_pct": "4.3",
    "de_minus_da_pp": "6.2"
  },
  {
    "skills": "kafka",
    "data_analyst_pct": "0.4",
    "data_engineer_pct": "11.3",
    "data_scientist_pct": "1.3",
    "de_minus_da_pp": "10.9"
  },
  {
    "skills": "databricks",
    "data_analyst_pct": "2.2",
    "data_engineer_pct": "11.3",
    "data_scientist_pct": "4.1",
    "de_minus_da_pp": "9.1"
  },
  {
    "skills": "gcp",
    "data_analyst_pct": "1.7",
    "data_engineer_pct": "10.0",
    "data_scientist_pct": "3.8",
    "de_minus_da_pp": "8.3"
  },
  {
    "skills": "nosql",
    "data_analyst_pct": "0.5",
    "data_engineer_pct": "9.3",
    "data_scientist_pct": "4.1",
    "de_minus_da_pp": "8.8"
  },
  {
    "skills": "redshift",
    "data_analyst_pct": "0.4",
    "data_engineer_pct": "8.8",
    "data_scientist_pct": "1.1",
    "de_minus_da_pp": "8.4"
  },
  {
    "skills": "powerpoint",
    "data_analyst_pct": "8.4",
    "data_engineer_pct": "1.0",
    "data_scientist_pct": "2.9",
    "de_minus_da_pp": "-7.4"
  },
  {
    "skills": "airflow",
    "data_analyst_pct": "0.8",
    "data_engineer_pct": "8.3",
    "data_scientist_pct": "1.7",
    "de_minus_da_pp": "7.5"
  },
  {
    "skills": "ssis",
    "data_analyst_pct": "2.0",
    "data_engineer_pct": "7.4",
    "data_scientist_pct": "1.3",
    "de_minus_da_pp": "5.4"
  },
  {
    "skills": "linux",
    "data_analyst_pct": "0.8",
    "data_engineer_pct": "7.4",
    "data_scientist_pct": "1.1",
    "de_minus_da_pp": "6.6"
  },
  {
    "skills": "tensorflow",
    "data_analyst_pct": "0.1",
    "data_engineer_pct": "0.6",
    "data_scientist_pct": "7.2",
    "de_minus_da_pp": "0.5"
  },
  {
    "skills": "go",
    "data_analyst_pct": "4.9",
    "data_engineer_pct": "3.0",
    "data_scientist_pct": "7.1",
    "de_minus_da_pp": "-1.9"
  },
  {
    "skills": "word",
    "data_analyst_pct": "6.5",
    "data_engineer_pct": "2.5",
    "data_scientist_pct": "2.9",
    "de_minus_da_pp": "-4.0"
  },
  {
    "skills": "git",
    "data_analyst_pct": "2.0",
    "data_engineer_pct": "6.3",
    "data_scientist_pct": "4.5",
    "de_minus_da_pp": "4.3"
  },
  {
    "skills": "sas",
    "data_analyst_pct": "5.9",
    "data_engineer_pct": "1.8",
    "data_scientist_pct": "6.3",
    "de_minus_da_pp": "-4.1"
  },
  {
    "skills": "sap",
    "data_analyst_pct": "5.6",
    "data_engineer_pct": "1.1",
    "data_scientist_pct": "1.6",
    "de_minus_da_pp": "-4.5"
  },
  {
    "skills": "c#",
    "data_analyst_pct": "0.6",
    "data_engineer_pct": "5.4",
    "data_scientist_pct": "0.8",
    "de_minus_da_pp": "4.8"
  },
  {
    "skills": "flow",
    "data_analyst_pct": "3.5",
    "data_engineer_pct": "5.3",
    "data_scientist_pct": "2.5",
    "de_minus_da_pp": "1.8"
  },
  {
    "skills": "pytorch",
    "data_analyst_pct": "0.1",
    "data_engineer_pct": "0.5",
    "data_scientist_pct": "5.0",
    "de_minus_da_pp": "0.4"
  },
  {
    "skills": "mongodb",
    "data_analyst_pct": "0.4",
    "data_engineer_pct": "4.9",
    "data_scientist_pct": "1.8",
    "de_minus_da_pp": "4.5"
  },
  {
    "skills": "kubernetes",
    "data_analyst_pct": "0.5",
    "data_engineer_pct": "4.9",
    "data_scientist_pct": "1.1",
    "de_minus_da_pp": "4.4"
  },
  {
    "skills": "shell",
    "data_analyst_pct": "0.5",
    "data_engineer_pct": "4.9",
    "data_scientist_pct": "0.8",
    "de_minus_da_pp": "4.4"
  },
  {
    "skills": "docker",
    "data_analyst_pct": "0.3",
    "data_engineer_pct": "4.9",
    "data_scientist_pct": "1.4",
    "de_minus_da_pp": "4.6"
  },
  {
    "skills": "vba",
    "data_analyst_pct": "4.7",
    "data_engineer_pct": "0.4",
    "data_scientist_pct": "1.6",
    "de_minus_da_pp": "-4.3"
  },
  {
    "skills": "terraform",
    "data_analyst_pct": "0.4",
    "data_engineer_pct": "4.7",
    "data_scientist_pct": "0.8",
    "de_minus_da_pp": "4.3"
  },
  {
    "skills": "dynamodb",
    "data_analyst_pct": "0.0",
    "data_engineer_pct": "4.2",
    "data_scientist_pct": "0.3",
    "de_minus_da_pp": "4.2"
  },
  {
    "skills": "gdpr",
    "data_analyst_pct": "4.1",
    "data_engineer_pct": "1.4",
    "data_scientist_pct": "2.7",
    "de_minus_da_pp": "-2.7"
  },
  {
    "skills": "qlik",
    "data_analyst_pct": "4.1",
    "data_engineer_pct": "1.8",
    "data_scientist_pct": "2.7",
    "de_minus_da_pp": "-2.3"
  },
  {
    "skills": "pandas",
    "data_analyst_pct": "0.6",
    "data_engineer_pct": "2.3",
    "data_scientist_pct": "3.9",
    "de_minus_da_pp": "1.7"
  },
  {
    "skills": "jira",
    "data_analyst_pct": "3.0",
    "data_engineer_pct": "3.8",
    "data_scientist_pct": "1.5",
    "de_minus_da_pp": "0.8"
  },
  {
    "skills": "postgresql",
    "data_analyst_pct": "0.5",
    "data_engineer_pct": "3.8",
    "data_scientist_pct": "1.1",
    "de_minus_da_pp": "3.3"
  },
  {
    "skills": "cassandra",
    "data_analyst_pct": "0",
    "data_engineer_pct": "3.8",
    "data_scientist_pct": "0.4",
    "de_minus_da_pp": "3.8"
  },
  {
    "skills": "pyspark",
    "data_analyst_pct": "0.5",
    "data_engineer_pct": "2.8",
    "data_scientist_pct": "3.7",
    "de_minus_da_pp": "2.3"
  },
  {
    "skills": "jenkins",
    "data_analyst_pct": "0.1",
    "data_engineer_pct": "3.6",
    "data_scientist_pct": "1.1",
    "de_minus_da_pp": "3.5"
  },
  {
    "skills": "t-sql",
    "data_analyst_pct": "0.7",
    "data_engineer_pct": "3.5",
    "data_scientist_pct": "0.6",
    "de_minus_da_pp": "2.8"
  },
  {
    "skills": "scikit-learn",
    "data_analyst_pct": "0.2",
    "data_engineer_pct": "0.1",
    "data_scientist_pct": "3.4",
    "de_minus_da_pp": "-0.1"
  },
  {
    "skills": "alteryx",
    "data_analyst_pct": "3.3",
    "data_engineer_pct": "0.8",
    "data_scientist_pct": "0.6",
    "de_minus_da_pp": "-2.5"
  },
  {
    "skills": "sharepoint",
    "data_analyst_pct": "3.2",
    "data_engineer_pct": "0.5",
    "data_scientist_pct": "1.5",
    "de_minus_da_pp": "-2.7"
  },
  {
    "skills": "bigquery",
    "data_analyst_pct": "0.5",
    "data_engineer_pct": "3.0",
    "data_scientist_pct": "1.7",
    "de_minus_da_pp": "2.5"
  },
  {
    "skills": "numpy",
    "data_analyst_pct": "0.1",
    "data_engineer_pct": "0.9",
    "data_scientist_pct": "3.0",
    "de_minus_da_pp": "0.8"
  }
]
*/

/*
Insights:
- SQL is the common foundation.
- Python is also important across all three, but much more heavily associated with DE/DS: 24.9% DA versus 49.7% DE and 52.8% DS
DA vs. DE:
- For DA, the distinctive stack is much more analysis/BI-oriented:
Excel, Tableu, PowerBI, R
- For DE, the distinctive stack is very clearly cloud + programming + distributed data infrastructure:
AWS,Python, Azure, Spark, Java, SnowFlake

DA foundation: SQL → Excel → Tableau/Power BI → Python
Then, if moving toward DE: Python → AWS/Azure → Spark → Snowflake/Databricks → orchestration/streaming tools

*/