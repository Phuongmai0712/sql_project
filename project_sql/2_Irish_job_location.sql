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
[
  {
    "job_title_short": "Business Analyst",
    "location_category": "Dublin - Non remote",
    "job_count": "642",
    "percentage_of_role": "60.1"
  },
  {
    "job_title_short": "Business Analyst",
    "location_category": "Ireland - Location Unspecified",
    "job_count": "124",
    "percentage_of_role": "11.6"
  },
  {
    "job_title_short": "Business Analyst",
    "location_category": "Remote Ireland",
    "job_count": "71",
    "percentage_of_role": "6.6"
  },
  {
    "job_title_short": "Business Analyst",
    "location_category": "Rest of Ireland",
    "job_count": "232",
    "percentage_of_role": "21.7"
  },
  {
    "job_title_short": "Cloud Engineer",
    "location_category": "Dublin - Non remote",
    "job_count": "208",
    "percentage_of_role": "56.7"
  },
  {
    "job_title_short": "Cloud Engineer",
    "location_category": "Ireland - Location Unspecified",
    "job_count": "69",
    "percentage_of_role": "18.8"
  },
  {
    "job_title_short": "Cloud Engineer",
    "location_category": "Remote Ireland",
    "job_count": "20",
    "percentage_of_role": "5.4"
  },
  {
    "job_title_short": "Cloud Engineer",
    "location_category": "Rest of Ireland",
    "job_count": "70",
    "percentage_of_role": "19.1"
  },
  {
    "job_title_short": "Data Analyst",
    "location_category": "Dublin - Non remote",
    "job_count": "1743",
    "percentage_of_role": "63.1"
  },
  {
    "job_title_short": "Data Analyst",
    "location_category": "Ireland - Location Unspecified",
    "job_count": "263",
    "percentage_of_role": "9.5"
  },
  {
    "job_title_short": "Data Analyst",
    "location_category": "Remote Ireland",
    "job_count": "185",
    "percentage_of_role": "6.7"
  },
  {
    "job_title_short": "Data Analyst",
    "location_category": "Rest of Ireland",
    "job_count": "571",
    "percentage_of_role": "20.7"
  },
  {
    "job_title_short": "Data Engineer",
    "location_category": "Dublin - Non remote",
    "job_count": "1184",
    "percentage_of_role": "61.5"
  },
  {
    "job_title_short": "Data Engineer",
    "location_category": "Ireland - Location Unspecified",
    "job_count": "237",
    "percentage_of_role": "12.3"
  },
  {
    "job_title_short": "Data Engineer",
    "location_category": "Remote Ireland",
    "job_count": "183",
    "percentage_of_role": "9.5"
  },
  {
    "job_title_short": "Data Engineer",
    "location_category": "Rest of Ireland",
    "job_count": "320",
    "percentage_of_role": "16.6"
  },
  {
    "job_title_short": "Data Scientist",
    "location_category": "Dublin - Non remote",
    "job_count": "944",
    "percentage_of_role": "66.2"
  },
  {
    "job_title_short": "Data Scientist",
    "location_category": "Ireland - Location Unspecified",
    "job_count": "137",
    "percentage_of_role": "9.6"
  },
  {
    "job_title_short": "Data Scientist",
    "location_category": "Remote Ireland",
    "job_count": "111",
    "percentage_of_role": "7.8"
  },
  {
    "job_title_short": "Data Scientist",
    "location_category": "Rest of Ireland",
    "job_count": "235",
    "percentage_of_role": "16.5"
  },
  {
    "job_title_short": "Machine Learning Engineer",
    "location_category": "Dublin - Non remote",
    "job_count": "140",
    "percentage_of_role": "55.1"
  },
  {
    "job_title_short": "Machine Learning Engineer",
    "location_category": "Ireland - Location Unspecified",
    "job_count": "34",
    "percentage_of_role": "13.4"
  },
  {
    "job_title_short": "Machine Learning Engineer",
    "location_category": "Remote Ireland",
    "job_count": "28",
    "percentage_of_role": "11.0"
  },
  {
    "job_title_short": "Machine Learning Engineer",
    "location_category": "Rest of Ireland",
    "job_count": "52",
    "percentage_of_role": "20.5"
  },
  {
    "job_title_short": "Senior Data Analyst",
    "location_category": "Dublin - Non remote",
    "job_count": "431",
    "percentage_of_role": "67.2"
  },
  {
    "job_title_short": "Senior Data Analyst",
    "location_category": "Ireland - Location Unspecified",
    "job_count": "45",
    "percentage_of_role": "7.0"
  },
  {
    "job_title_short": "Senior Data Analyst",
    "location_category": "Remote Ireland",
    "job_count": "51",
    "percentage_of_role": "8.0"
  },
  {
    "job_title_short": "Senior Data Analyst",
    "location_category": "Rest of Ireland",
    "job_count": "114",
    "percentage_of_role": "17.8"
  },
  {
    "job_title_short": "Senior Data Engineer",
    "location_category": "Dublin - Non remote",
    "job_count": "484",
    "percentage_of_role": "59.8"
  },
  {
    "job_title_short": "Senior Data Engineer",
    "location_category": "Ireland - Location Unspecified",
    "job_count": "100",
    "percentage_of_role": "12.4"
  },
  {
    "job_title_short": "Senior Data Engineer",
    "location_category": "Remote Ireland",
    "job_count": "110",
    "percentage_of_role": "13.6"
  },
  {
    "job_title_short": "Senior Data Engineer",
    "location_category": "Rest of Ireland",
    "job_count": "115",
    "percentage_of_role": "14.2"
  },
  {
    "job_title_short": "Senior Data Scientist",
    "location_category": "Dublin - Non remote",
    "job_count": "377",
    "percentage_of_role": "69.0"
  },
  {
    "job_title_short": "Senior Data Scientist",
    "location_category": "Ireland - Location Unspecified",
    "job_count": "62",
    "percentage_of_role": "11.4"
  },
  {
    "job_title_short": "Senior Data Scientist",
    "location_category": "Remote Ireland",
    "job_count": "42",
    "percentage_of_role": "7.7"
  },
  {
    "job_title_short": "Senior Data Scientist",
    "location_category": "Rest of Ireland",
    "job_count": "65",
    "percentage_of_role": "11.9"
  },
  {
    "job_title_short": "Software Engineer",
    "location_category": "Dublin - Non remote",
    "job_count": "687",
    "percentage_of_role": "50.4"
  },
  {
    "job_title_short": "Software Engineer",
    "location_category": "Ireland - Location Unspecified",
    "job_count": "261",
    "percentage_of_role": "19.1"
  },
  {
    "job_title_short": "Software Engineer",
    "location_category": "Remote Ireland",
    "job_count": "95",
    "percentage_of_role": "7.0"
  },
  {
    "job_title_short": "Software Engineer",
    "location_category": "Rest of Ireland",
    "job_count": "321",
    "percentage_of_role": "23.5"
  }
]
*/

/*
Insights:
- Dublin dominates Irish data-job market.
- DE showed a somewhat higher share of remote opportunities, especially Senior DE has 13.6% remote, the highest remote share observed.
- Software Engineer seems less Dublin-concentrated than the data roles. However, with 19.1% jobs unspecified location, I can not come up with a firm conclusion.
*/