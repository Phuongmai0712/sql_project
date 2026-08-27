/*
Question 5:
For DA, DE roles in Ireland, how do skill requirements change from early-career to senior?
- Group junior, graduate and internship titles as Early Career.
- Compare skill mention rates with genral and senior roles within each role family.
- Why? Highlight skills that become more or less common as roles progress.
*/

WITH classified_jobs AS (
    SELECT
        job_id,
        CASE
            WHEN job_title_short IN ('Data Analyst', 'Senior Data Analyst')
                THEN 'Data Analyst'

            WHEN job_title_short IN ('Data Engineer', 'Senior Data Engineer')
                THEN 'Data Engineer'
        END AS role_family,

        CASE
            WHEN LOWER(job_title) ~ '(^|[^a-z])(manager|head|director|vice president|vp|avp|chief|supervisor)([^a-z]|$)'
                THEN 'Leadership'
            WHEN job_title_short IN ('Senior Data Analyst', 'Senior Data Engineer')
                OR LOWER(job_title) ~ '(^|[^a-z])(senior|sr\.?|principal|staff|lead|expert|experienced)([^a-z]|$)'
                THEN 'Senior / Advanced IC'
            WHEN LOWER(job_title) ~ '(^|[^a-z])(intern|internship|graduate|junior|entry[ -]?level)([^a-z]|$)'
                THEN 'Early Career'
            ELSE 'General IC'
        END AS career_stage

    FROM job_postings_fact
    WHERE job_country = 'Ireland'
      AND job_title_short IN ('Data Analyst', 'Senior Data Analyst', 'Data Engineer', 'Senior Data Engineer')
),

/*
Count total jobs in each group.
*/

stage_totals AS (
    SELECT
        role_family,
        career_stage,
        COUNT(DISTINCT job_id) AS total_jobs
    FROM classified_jobs
    WHERE career_stage IN ('Early Career', 'General IC', 'Senior / Advanced IC')
    GROUP BY
        role_family,
        career_stage
),



/*
Count how many jobs mention each skill.
*/

skill_counts AS (
    SELECT
        cj.role_family,
        cj.career_stage,
        s.skills,
        COUNT(DISTINCT cj.job_id) AS jobs_with_skill
    FROM classified_jobs cj
    JOIN skills_job_dim sj ON cj.job_id = sj.job_id
    JOIN skills_dim s ON sj.skill_id = s.skill_id
    WHERE cj.career_stage IN ('Early Career', 'General IC', 'Senior / Advanced IC')
    GROUP BY
        cj.role_family,
        cj.career_stage,
        s.skills
),


/*
Calculate skill prevalence percentage.
Example: 70 out of 100 early-career DA jobs mention SQL = 70%
*/

skill_rates AS (
    SELECT
        sc.role_family,
        sc.career_stage,
        sc.skills,
        sc.jobs_with_skill,
        st.total_jobs,
        ROUND(100.0 * sc.jobs_with_skill / NULLIF(st.total_jobs,0), 1) AS skill_pct
    FROM skill_counts sc
    JOIN stage_totals st ON sc.role_family = st.role_family AND sc.career_stage = st.career_stage
),

/*
Transform each career-stage results into comparison columns.
*/
skill_matrix AS (
    SELECT
        role_family,
        skills,
        MAX(
            CASE
                WHEN career_stage = 'Early Career'
                THEN skill_pct
            END
        ) AS early_career_pct,

        MAX(
            CASE
                WHEN career_stage = 'General IC'
                THEN skill_pct
            END
        ) AS general_ic_pct,

        MAX(
            CASE
                WHEN career_stage = 'Senior / Advanced IC'
                THEN skill_pct
            END
        ) AS senior_pct
    FROM skill_rates
    GROUP BY
        role_family,
        skills
)

SELECT
    role_family,
    skills,
    COALESCE(early_career_pct, 0) AS early_career_pct,
    COALESCE(general_ic_pct, 0) AS general_ic_pct,
    COALESCE(senior_pct, 0) AS senior_pct,
    COALESCE(senior_pct,0) - COALESCE(early_career_pct,0) AS senior_minus_early_pp
FROM skill_matrix

-- Remove very rare skills 
WHERE GREATEST(
        COALESCE(early_career_pct,0),
        COALESCE(general_ic_pct,0),
        COALESCE(senior_pct,0)
      ) >= 5

ORDER BY
    role_family,
    COALESCE(senior_pct,0) - COALESCE(early_career_pct,0);

/*
Insights:
- SQL is fundamental for both DA, DE positions.
- Excel appears morefrequently in Early-stage career 
- Python becomes increasingly important as career progress.
- DA doesn't show too much difference in skill required bw stages. Building dashboard, SQL, Python and cloud awareness could help bridge the gap between entry-level and experienced analyst roles.
- DE shows a clearer technical progress path: SQL & Python are more emphasized in higher stage.
The largest progression gaps appear in infrastructure and cloud technologies: AWS, Kafka, Kubernetes
*/