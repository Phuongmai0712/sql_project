/*
Question 2:
Where were data opportunities located in Ireland ?
- Compare Dublin, the rest of Ireland, remote and unspecified locations.
- Calculate each location's share within each role separately.
- Why? Shows whether data careers were concentrated in Dublin, elsewhere in Ireland, or available remotely.
*/

WITH location_job AS (
    SELECT
        job_title_short,
        CASE
            WHEN job_work_from_home = TRUE THEN 'Remote Ireland'
            WHEN job_location LIKE '%Dublin%' THEN 'Dublin - Non remote' 
            WHEN job_location LIKE 'Ireland%' THEN 'Ireland - Location Unspecified'
            ELSE 'Rest of Ireland'
        END AS location_category
    FROM job_postings_fact
    WHERE job_country = 'Ireland'
)

SELECT
    job_title_short,
    location_category,
    COUNT(*) as job_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY job_title_short), 1) AS percentage_of_role
FROM location_job
GROUP BY job_title_short, location_category
ORDER BY job_title_short;

/*
Insights:
- Dublin dominates Irish data-job market.
- DE showed a somewhat higher share of remote opportunities, especially Senior DE has 13.6% remote, the highest remote share observed.
- Software Engineer seems less Dublin-concentrated than the data roles. However, with 19.1% jobs unspecified location, I can not come up with a firm conclusion.
*/