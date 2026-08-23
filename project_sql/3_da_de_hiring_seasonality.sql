
/*
Question 3: 
How did Irish DA/DE posting activity vary through 2023,
and when were early-career roles advertised?
- Track monthly DA and DE posting volume.
- Identify explicit junior, graduate and internship opportunities.
- Compare early-career share across the year.
*/

WITH classified_jobs AS (
    SELECT
        job_id,
        job_title_short,
        job_title,
        job_posted_date,
        CASE
            WHEN LOWER(job_title) LIKE '%intern%' AND LOWER(job_title) NOT LIKE '%interna%' THEN 'Intern'
            WHEN LOWER(job_title) LIKE '%gradua%' THEN 'Graduate'
            WHEN (LOWER(job_title) LIKE '%junior%' OR LOWER(job_title) LIKE '%entry%level') AND LOWER(job_title) NOT LIKE '%expert%' THEN 'Junior/Entry'
            ELSE 'Other'
        END AS career_stage
    FROM job_postings_fact
    WHERE job_country = 'Ireland'
      AND job_title_short IN ('Data Analyst', 'Data Engineer')
      AND EXTRACT(YEAR FROM job_posted_date) = 2023
)

SELECT
    EXTRACT(MONTH FROM job_posted_date) AS month_posted,
    COUNT(*) AS total_jobs,
    COUNT(*) FILTER (WHERE job_title_short = 'Data Analyst') AS data_analyst_jobs,
    COUNT(*) FILTER (WHERE job_title_short = 'Data Engineer') AS data_engineer_jobs,
    COUNT(*) FILTER (WHERE career_stage = 'Junior/Entry') AS junior_entry_jobs,
    COUNT(*) FILTER (WHERE career_stage = 'Graduate') AS graduate_jobs,
    COUNT(*) FILTER (WHERE career_stage = 'Intern') AS intern_jobs,
    COUNT(*) FILTER (WHERE career_stage IN ('Junior/Entry', 'Graduate', 'Intern')) AS total_early_career_jobs,
    ROUND(100.0 * COUNT(*) FILTER (WHERE career_stage IN ('Junior/Entry', 'Graduate', 'Intern')) / COUNT(*), 1) AS early_career_pct
FROM classified_jobs
GROUP BY month_posted
ORDER BY month_posted;



/*
Insights:

*/