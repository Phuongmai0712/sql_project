--1. Define analysis period
SELECT
    MIN(job_posted_date)::Date as earliest_job_post,
    MAX(job_posted_date)::Date as latest_job_post,
    COUNT(*) as total_jobs
FROM job_postings_fact;
/*
[
  {
    "earliest_job_post": "2022-12-31",
    "latest_job_post": "2023-12-31",
    "total_jobs": "787686"
  }
]
*/

--2. Duplicate job_id check
SELECT
  COUNT(*) as job_count,
  COUNT(DISTINCT job_id) as job_id_count
FROM job_postings_fact
/*[
  {
    "job_count": "787686",
    "job_id_count": "787686"
  }
]
*/

--3. Salary coverage (a lot of jobs have NULL salary)
SELECT
    job_title_short,
    COUNT(*) as job_count,
    COUNT(salary_year_avg) as jobs_with_salary,
    ROUND (100.0 * COUNT(salary_year_avg) / COUNT(*), 1) as percent_salary_coverage
FROM job_postings_fact
GROUP BY job_title_short;

/* 
Comment: salary coverage is low, only 0.5 - 4.5% varied across different roles. 
*/

--4. Skill coverage (as some jobs do not mention skills)
SELECT 
    COUNT (DISTINCT f.job_id) AS total_jobs,
    COUNT (DISTINCT skj.job_id) AS jobs_with_skills
FROM job_postings_fact f
LEFT JOIN skills_job_dim skj ON f.job_id = skj.job_id;
/*
[
  {
    "total_jobs": "787686",
    "jobs_with_skills": "670364"
  }
]
*/

--5. How much percentage of each role is remote?
SELECT
    job_title_short,
    COUNT(*) as job_count,
    COUNT(*) FILTER (
        WHERE job_work_from_home = TRUE
    ) AS remote_count,
    ROUND(100.0 * COUNT(*) FILTER (WHERE job_work_from_home = TRUE) / COUNT(*), 1) as percent_remote 
FROM job_postings_fact 
GROUP BY job_title_short
ORDER BY percent_remote DESC;
/*
[
  {
    "job_title_short": "Senior Data Engineer",
    "job_count": "44692",
    "remote_count": "6564",
    "percent_remote": "14.7"
  },
  {
    "job_title_short": "Data Engineer",
    "job_count": "186679",
    "remote_count": "21261",
    "percent_remote": "11.4"
  },
  {
    "job_title_short": "Machine Learning Engineer",
    "job_count": "14106",
    "remote_count": "1480",
    "percent_remote": "10.5"
  },
  {
    "job_title_short": "Senior Data Scientist",
    "job_count": "37076",
    "remote_count": "3809",
    "percent_remote": "10.3"
  },
  {
    "job_title_short": "Data Scientist",
    "job_count": "172726",
    "remote_count": "14534",
    "percent_remote": "8.4"
  },
  {
    "job_title_short": "Senior Data Analyst",
    "job_count": "29289",
    "remote_count": "2352",
    "percent_remote": "8.0"
  },
  {
    "job_title_short": "Data Analyst",
    "job_count": "196593",
    "remote_count": "13331",
    "percent_remote": "6.8"
  },
  {
    "job_title_short": "Software Engineer",
    "job_count": "45019",
    "remote_count": "2918",
    "percent_remote": "6.5"
  },
  {
    "job_title_short": "Business Analyst",
    "job_count": "49160",
    "remote_count": "2786",
    "percent_remote": "5.7"
  },
  {
    "job_title_short": "Cloud Engineer",
    "job_count": "12346",
    "remote_count": "571",
    "percent_remote": "4.6"
  }
]
*/

/*
Comment: 4.6% - 14.7% of jobs are remote
*/

--6. Job market in Ireland
SELECT
    job_title_short,
    COUNT(*) as job_count_ie,
    COUNT(salary_year_avg) as jobs_with_salary
FROM job_postings_fact
WHERE job_country = 'Ireland'
GROUP BY job_title_short
ORDER BY job_count_ie DESC;
/*
[
  {
    "job_title_short": "Data Analyst",
    "job_count_ie": "2762",
    "jobs_with_salary": "18"
  },
  {
    "job_title_short": "Data Engineer",
    "job_count_ie": "1924",
    "jobs_with_salary": "9"
  },
  {
    "job_title_short": "Data Scientist",
    "job_count_ie": "1427",
    "jobs_with_salary": "6"
  },
  {
    "job_title_short": "Software Engineer",
    "job_count_ie": "1364",
    "jobs_with_salary": "1"
  },
  {
    "job_title_short": "Business Analyst",
    "job_count_ie": "1069",
    "jobs_with_salary": "0"
  },
  {
    "job_title_short": "Senior Data Engineer",
    "job_count_ie": "809",
    "jobs_with_salary": "5"
  },
  {
    "job_title_short": "Senior Data Analyst",
    "job_count_ie": "641",
    "jobs_with_salary": "3"
  },
  {
    "job_title_short": "Senior Data Scientist",
    "job_count_ie": "546",
    "jobs_with_salary": "4"
  },
  {
    "job_title_short": "Cloud Engineer",
    "job_count_ie": "367",
    "jobs_with_salary": "0"
  },
  {
    "job_title_short": "Machine Learning Engineer",
    "job_count_ie": "254",
    "jobs_with_salary": "5"
  }
]
*/

/*
Comment:
- The non-senior posititon of DA,DE,DS makes up 70.6% of the dataset.
- In Ireland subset, only 0-18 salary figures for each role. 
*/

--7. Explore job opportunity in different counties of Ireland
SELECT
    job_location,
    COUNT(*) as job_count
FROM job_postings_fact
WHERE job_country LIKE '%Ireland%'
GROUP BY job_location
ORDER BY job_count DESC;
/*
Comment:
- Dublin dominates the Irish job market.
- Cork, Galway, and Limerick are the main secondary locations.
*/

--8. Where Irish jobs are posted? 
SELECT
    job_via,
    COUNT(*) as job_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) as job_pct
FROM job_postings_fact
WHERE job_country LIKE '%Ireland%' AND job_title_short LIKE '%Data%'
GROUP BY job_via 
ORDER BY job_count DESC;
/*
Comment:
- BeBee Ireland, LinkedIn, and Trabajo.org alone account for roughly half of all Irish postings, followed by Indeed and IrishJobs.ie
*/

select count(*) from job_postings_fact
where job_title_short like 'Data Analyst'
and job_country = 'Ireland'