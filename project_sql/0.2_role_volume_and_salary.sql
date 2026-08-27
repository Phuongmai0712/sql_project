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
Insights:
- Data Analyst had the highest job volume (197K postings), followed closely by Data Engineer (187K) and Data Scientist (173K).
- Data Engineer and Data Scientist offered considerably higher median salaries than Data Analyst: $125K and $127.5K versus $90K.
- Seniority produced a clear salary premium. Median salaries increased by about 18% for Data Engineers, 22% for Data Scientists and 24% for Data Analysts.
- Average salaries were generally above medians, while some maximum salaries were extremely high. This is right-skewed salary distributions -> the median more representative than the mean or maximum.
*/
