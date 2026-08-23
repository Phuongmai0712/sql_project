/*
Which employers provide the largest Data Analyst and Data Engineer
opportunity pool for early-career candidates in Ireland?
- Compare DA/DE posting volume by employer.
- Identify companies that explicitly advertised junior, graduate or intern roles.
- Include general positions as they are also potential target (still friendly to graduates)
- Exclude clearly senior and leadership roles from the target pool.
- Why? This provides an employer-targeting view
*/

WITH target_jobs AS (
    SELECT
        job_id,
        company_id,
        job_title_short,
        job_title,
        CASE
            WHEN LOWER(job_title) ~ '(^|[^a-z])(manager|head|director|vice president|vp|avp|chief|supervisor)([^a-z]|$)'
                THEN 'Leadership'
            WHEN LOWER(job_title) ~ '(^|[^a-z])(senior|sr\.?|principal|staff|lead|expert|experienced)([^a-z]|$)'
                THEN 'Senior'
            WHEN LOWER(job_title) LIKE '%intern%' AND LOWER(job_title) NOT LIKE '%interna%' THEN 'Intern'
            WHEN LOWER(job_title) LIKE '%gradua%' THEN 'Graduate'
            WHEN LOWER(job_title) LIKE '%junior%' OR LOWER(job_title) LIKE '%entry%level' THEN 'Junior/Entry'
            ELSE 'General Positions'
        END AS career_stage
    FROM job_postings_fact
    WHERE job_country = 'Ireland'
      AND job_title_short IN ('Data Analyst', 'Data Engineer')
)

SELECT
    c.name AS company,
    COUNT(*) AS potential_target_jobs,
    COUNT(*) FILTER (WHERE tj.job_title_short = 'Data Analyst') AS data_analyst_jobs,
    COUNT(*) FILTER (WHERE tj.job_title_short = 'Data Engineer') AS data_engineer_jobs,
    COUNT(*) FILTER (WHERE career_stage = 'Intern') AS intern_jobs,
    COUNT(*) FILTER (WHERE career_stage = 'Graduate') AS graduate_jobs,
    COUNT(*) FILTER (WHERE career_stage = 'Junior/Entry') AS junior_entry_jobs,
    COUNT(*) FILTER (WHERE career_stage = 'General Positions') AS general_technical_jobs,
    ROUND(100.0 * COUNT(*) FILTER (
        WHERE career_stage IN ('Intern', 'Graduate', 'Junior/Entry')
        ) / COUNT(*), 1) AS total_early_career_pct
FROM target_jobs tj
JOIN company_dim c ON tj.company_id = c.company_id
WHERE career_stage IN ('Intern', 'Graduate', 'Junior/Entry', 'General Positions')
GROUP BY c.name
HAVING COUNT(*) >= 5
ORDER BY
    COUNT(*) FILTER (WHERE career_stage IN ('Intern', 'Graduate', 'Junior/Entry')) DESC,
    potential_target_jobs DESC;