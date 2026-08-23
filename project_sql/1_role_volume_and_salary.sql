/*
Question 1:
How salary and opportunity differed between roles? 
- Compare posting volume, mix, max, average, median salary by roles.
- Because salary coverage in the Irish subset too small, insufficient for reliable comparison, I use whole dataset to examine relative salary differences between role
*/

SELECT 
    job_title_short,
    COUNT(*) as job_count,
    MIN(salary_year_avg) as min_salary,
    MAX(salary_year_avg) as max_salary,
    AVG(salary_year_avg) as avg_salary,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary_year_avg) AS median_salary
FROM job_postings_fact
GROUP BY job_title_short
ORDER BY job_count DESC

/*
[
  {
    "job_title_short": "Data Analyst",
    "job_count": "196593",
    "min_salary": "25000.0",
    "max_salary": "650000.0",
    "avg_salary": "93875.788390364726",
    "median_salary": 90000
  },
  {
    "job_title_short": "Data Engineer",
    "job_count": "186679",
    "min_salary": "15000.0",
    "max_salary": "525000.0",
    "avg_salary": "130266.870366905079",
    "median_salary": 125000
  },
  {
    "job_title_short": "Data Scientist",
    "job_count": "172726",
    "min_salary": "27000.0",
    "max_salary": "960000.0",
    "avg_salary": "135929.476302786450",
    "median_salary": 127500
  },
  {
    "job_title_short": "Business Analyst",
    "job_count": "49160",
    "min_salary": "16500.0",
    "max_salary": "387460.0",
    "avg_salary": "91071.043481564019",
    "median_salary": 85000
  },
  {
    "job_title_short": "Software Engineer",
    "job_count": "45019",
    "min_salary": "28000.0",
    "max_salary": "375000.0",
    "avg_salary": "112777.641674440299",
    "median_salary": 99150
  },
  {
    "job_title_short": "Senior Data Engineer",
    "job_count": "44692",
    "min_salary": "35000.0",
    "max_salary": "425000.0",
    "avg_salary": "145866.871765213300",
    "median_salary": 147500
  },
  {
    "job_title_short": "Senior Data Scientist",
    "job_count": "37076",
    "min_salary": "45000.0",
    "max_salary": "890000.0",
    "avg_salary": "154050.031829218565",
    "median_salary": 155000
  },
  {
    "job_title_short": "Senior Data Analyst",
    "job_count": "29289",
    "min_salary": "30000.0",
    "max_salary": "425000.0",
    "avg_salary": "114104.053272692138",
    "median_salary": 111175
  },
  {
    "job_title_short": "Machine Learning Engineer",
    "job_count": "14106",
    "min_salary": "30000.0",
    "max_salary": "325000.0",
    "avg_salary": "126785.905759162304",
    "median_salary": 106000
  },
  {
    "job_title_short": "Cloud Engineer",
    "job_count": "12346",
    "min_salary": "42000.0",
    "max_salary": "280000.0",
    "avg_salary": "111268.453846153846",
    "median_salary": 90000
  }
]
*/

/*
Insights:
- Data Analyst had the highest job volume (197K postings), followed closely by Data Engineer (187K) and Data Scientist (173K).
- Data Engineer and Data Scientist offered considerably higher median salaries than Data Analyst: $125K and $127.5K versus $90K.
- Seniority produced a clear salary premium. Median salaries increased by about 18% for Data Engineers, 22% for Data Scientists and 24% for Data Analysts.
- Average salaries were generally above medians, while some maximum salaries were extremely high. This is right-skewed salary distributions -> the median more representative than the mean or maximum.
*/