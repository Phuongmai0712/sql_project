/*
Question 7:
Which sources were most useful for finding Irish Data Analyst and Data Engineer opportunities?
- Compare DA and DE posting volume by source.
- Measure employer coverage and remote-job share.
- Identify sources that also contained explicit early-career opportunities.
- Why? to identify job-search channels.
*/

WITH target_jobs AS (
    SELECT
        job_id,
        company_id,
        job_via,
        job_title_short,
        job_work_from_home,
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
    job_via,
    COUNT(*) FILTER (WHERE job_title_short = 'Data Analyst') AS data_analyst_jobs,
    COUNT(*) FILTER (WHERE job_title_short = 'Data Engineer') AS data_engineer_jobs,
    COUNT(*) AS potential_target_jobs,
    COUNT(DISTINCT company_id) AS unique_companies,
    COUNT(*) FILTER (WHERE career_stage = 'Intern') AS intern_jobs,
    COUNT(*) FILTER (WHERE career_stage = 'Graduate') AS graduate_jobs,
    COUNT(*) FILTER (WHERE career_stage = 'Junior/Entry') AS junior_entry_jobs,
    COUNT(*) FILTER (WHERE career_stage = 'General Positions') AS general_technical_jobs,
    ROUND(100.0 * COUNT(*) FILTER (
        WHERE career_stage IN ('Intern', 'Graduate', 'Junior/Entry')
        ) / COUNT(*), 1) AS total_early_career_pct,
    ROUND(
        100.0
        * COUNT(*) FILTER (
            WHERE job_work_from_home = TRUE
        )
        / COUNT(*),
        1
    ) AS remote_pct

FROM target_jobs
GROUP BY job_via
ORDER BY 
    COUNT(*) FILTER (WHERE career_stage IN ('Intern', 'Graduate', 'Junior/Entry')) DESC,
    potential_target_jobs DESC;

/*:
Insights:
- BeBee Ireland & LinkedIn provide the largest pool of opportunities and should be the primary job-search channels
- The largest sources had relatively low explicit early-career percentages (BeBee: 2.7%, LinkedIn: 2.6%, Trabajo.org: 3.1%), but still contain greatest number of early-career opportunities.
- IrishJobs.ie stands out for remote opportunities (44.8%)
*/
