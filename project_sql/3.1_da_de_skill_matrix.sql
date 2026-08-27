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