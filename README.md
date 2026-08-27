# Exploring the Irish Data Job Market

> A PostgreSQL project looking at a question that matters to me as a FinTech graduate who interested in Data Analyst, Data Engineer roles: **If I want to start a data career in Ireland, how should I prepare?**

## Introduction

When I started this project, my main goal was to get a general view of the Irish data job market in 2023. After following [Luke Barousse's SQL course](https://www.youtube.com/watch?v=7mz73uXD9DA&t=13315s) and working with his job-postings dataset, I realised there was much more I could explore than just the overall number of jobs.

As I looked deeper into the data, I became interested in the opportunities available for someone entering the Irish market. I decided to focus especially on Data Analyst and Data Engineer roles. I wanted to understand where these jobs were located, how hiring changed throughout the year, which skills employers asked for, how those skills changed with seniority, which employers were active, and which job sites were most useful.

This project became both a job-market analysis and a way for me to practise SQL with a real dataset.

### What I found

- **Data Analyst had more openings.** After removing titles that were clearly senior, the dataset contained 2,762 Irish Data Analyst jobs and 1,924 Data Engineer jobs. 
- **Most jobs were in Dublin.** Around 63% of analyst roles and 62% of engineer roles were Dublin-based and not remote.
- **SQL is important for both paths.** It appeared in 44.4% of analyst postings and 53.4% of engineer postings.
- **The paths become different after the basics.** Analyst jobs leaned towards Excel and BI tools. Engineer jobs asked more often for Python, cloud platforms and big-data tools.
- **There were not many jobs for early-career stage.** Only 3.1% of the DA/DE Irish jobs in 2023 was labelled junior, graduate or intern.
- **LinkedIn and BeBee had the largest number of postings**, also I found specific company websites had offering DA/DE graduate/intern positions.

## Background

The main question behind the project was:

> As someone entering the Irish data job market, especially considering Data Analyst and Data Engineer paths, where are my opportunities, what skills should I prioritise, which employers should I target, and where should I look for jobs?

I broke this into five smaller questions:

1. Where are DA and DE jobs located in Ireland?
2. How did DA and DE job-posting activity change across the months of 2023?
3. Which skills are shared between DA and DE roles, which are specific to each path, and how do skill requirements change from early-career to senior positions?
4. Which employers posted the most DA/DE opportunities, particularly roles that could suit early-career applicants?
5. Which job sites had the most useful postings?

The full dataset has **787,686 job postings**, covering 31 December 2022 to 31 December 2023. A total of 670,364 postings, or 85.1%, had at least one skill attached.

I used the full dataset for some general checks. After that, I narrowed the analysis to Ireland and mainly focused on non-senior Data Analyst and Data Engineer roles.

## Tools I used

- **PostgreSQL** to store, explore and query the data
- **Visual Studio Code** to organise the SQL files and connect to PostgreSQL
- **SQL** for the analysis
- **Python and Matplotlib** to create the charts in this README

Some of the SQL techniques I practised were:

- Common table expressions (CTEs)
- CASE statements
- FILTER with aggregate functions
- Regular expressions and text matching
- SUM() OVER() and AVG() OVER()
- PARTITION BY
- Percentage and ranking calculations

## The analysis

### 1. Where are the opportunities?

Because I am looking at the market from the position of someone starting a data career, I excluded senior titles. This left **2,762 Data Analyst postings** and **1,924 Data Engineer postings** in Ireland.

Data Analyst therefore offered about **44% more non-senior postings** than Data Engineer. This does not prove that analyst roles are easier to get, but it does suggest a wider pool of possible openings for an early-career search.

![Data Analyst and Data Engineer postings by Irish location category](assets/01_opportunity_location.png)

Dublin dominated both paths: **63.1%** of Data Analyst postings and **61.5%** of Data Engineer postings were Dublin-based and non-remote.

Interestingly, outside-Dublin data Analyst roles were slightly more spread across the rest of Ireland, while Data Engineer had the stronger remote share (**9.5% versus 6.7%**). 

For my own job search, I would focus mainly on Dublin. Cork, Galway, Limerick are the next 3 counties in order of data job volume, so I would still set alerts for these locations. Remote roles are worth checking too, but I should not depend on them.

### 2. When were companies hiring?

![Monthly Irish Data Analyst and Data Engineer postings](assets/02_hiring_seasonality.png)

January was the busiest month in the data, with 790 combined Data Analyst and Data Engineer postings.

The numbers were generally lower later in the year, especially in November and December. This could mean the start of the year is a useful time to apply more actively.

But I would be careful with that conclusion. This is only one year of data, and changes in data collection may have affected the pattern. I would want another year or two before calling it a normal hiring cycle.

Another result stood out to me. Only **145 out of 4,678 postings**, or **3.1%**, were clearly labelled as junior, graduate or intern roles.

| Title category | Number of postings | Share of all DA/DE postings |
|---|---:|---:|
| Junior or entry-level | 77 | 1.6% |
| Graduate | 41 | 0.9% |
| Intern | 27 | 0.6% |
| **All explicitly early-career titles** | **145** | **3.1%** |
| General or other titles | 4,533 | 96.9% |

That does not mean the remaining jobs were all senior. Many had general titles. It shows why searching only for “junior data analyst” or “graduate data engineer” can be too limiting. I should also read normal job descriptions and decide whether the requirements are realistic for me.

### 3. Which skills should I learn?

![Skill demand comparison for Data Analyst and Data Engineer roles](assets/03_skill_matrix.png)

SQL was the strongest shared skill. That makes it the best first priority, no matter which path I choose.

Python was also useful for both, but it was much more common in Data Engineer jobs:

- Data Analyst: 24.9%
- Data Engineer: 49.7%

After SQL and Python, the skill lists started to separate.

| Data Analyst | Data Engineer |
| --- | --- |
| Excel | AWS or Azure |
| Tableau | Spark |
| Power BI | Java |
| Business reporting | Snowflake |
| Presenting results | Kafka and Airflow |

For Data Analyst roles, Excel appeared in 33.2% of postings. Tableau and Power BI were also common. This path looks more focused on querying data, finding useful information and presenting it clearly.

For Data Engineer roles, cloud and platform tools mattered much more. AWS appeared in 36.2% of postings, Azure in 29.5% and Spark in 20.6%.

I also compared early-career and senior postings. SQL became more common at senior level for both paths. For Data Engineers, the biggest senior-level increases were AWS, Kafka, NoSQL, Kubernetes and GCP.

Because I want to start with Data Analyst skills, become ready for analyst roles, and then gradually move towards Data Engineering. My learning order would be:

1. Build a strong SQL base. I want to be comfortable with joins, CTEs, window functions and writing queries that answer business questions. SQL is the clearest link between both careers.

2. Become ready for Data Analyst work. I already have some experience with Power BI, so my next priorities are advanced Excel and Tableau, which will expose me to different ways of analysing and presenting data. Also, I want to learn on how to improve refresh and automation processes so that reports update consistently and fast.

3. Use Python for analysis and automation. I will focus first on Python, pandas and working with files or APIs. This can improve my analyst projects while also preparing me for more technical work later.

4. Develop better working habits. I will use Git, organise projects properly and write clear documentation. 

5. Deepen my understanding of how data moves. I had chance to use SQL in OneLake, worked with Fabric data pipelines, and supported Power BI semantic models and dashboards. This gave me practical exposure to the process from raw business data to reporting-ready models, although I am still early in developing these skills. My next step is to rebuild a similar workflow independently: collect data, transform it with SQL or Python, model and load it into a database, automate the pipeline, and connect the final tables to a dashboard. This would help me understand each stage more deeply.

6. Add Data Engineering tools gradually. After I understand databases and pipelines, I will choose one cloud platform—AWS or Azure—and learn the services needed for one complete project. I would leave tools such as Spark, Airflow and Kafka until I have a real reason to use them.

This route fits me better than trying to study two separate skill lists. It gives me a realistic first target in Data Analysis, while each later project can include more engineering work. I still would not try to learn every tool in the dataset. Being able to explain a few complete projects is more useful than listing many tools I have only tried once.

### 4. Which employers should I target?

For this query, I removed jobs that were clearly senior or leadership roles. I then looked at employers with Data Analyst or Data Engineer postings, including general roles and jobs clearly marked as junior, graduate or intern.

| Employer or recruiter | Why it caught my attention |
| --- | --- |
| UnitedHealth Group | 42 possible target roles, including 5 junior/entry roles |
| Reperio Human Capital | 62 roles and strong Data Engineer coverage |
| Ryanair | 15 analyst roles, including 4 graduate roles |
| State Street | 24 roles, including 2 internships |
| Dunnes Stores | 14 DA/DE roles, including 2 graduate roles |
| Optum | An even mix of analyst and engineer jobs |
| Bank of Ireland | 36 roles across both paths |

This is a starting watchlist, not a ranking of the best employers.

Reperio and Hays are recruiters, so their postings may lead to several different employers. Company names can also appear in more than one form. I noticed one unusually high result for Kolle Rebbe, with 110 target DA/DE postings. However, all related records came from BeBee Ireland or Trabajo.org and covered an unusually broad range of Dublin roles. Since Kolle Rebbe is a Hamburg-based creative agency and I could not verify this level of Irish data recruitment, I treated the result as a likely employer-attribution error and excluded it from the employer comparison.

I would also search for related titles. “Data Analyst” and “Data Engineer” are not the only options. BI Analyst, Reporting Analyst, Analytics Engineer, ETL Developer and Database Developer could lead to similar work.

### 5. Where should I search?

![Largest job sources for non-senior Irish DA and DE postings](assets/04_job_sources.png)

BeBee Ireland and LinkedIn had the largest job pools in this dataset. Trabajo.org and Indeed came next.

IrishJobs.ie had fewer jobs, but 44.8% of its target postings were marked as remote.

I would not rely too much on these percentages. This is historical data, and job boards can repeat the same vacancy. My plan would be:

1. Use BeBee and LinkedIn for broad coverage of jobs/employers, company updates and recruiter activity.
2. Use IrishJobs.ie as a smaller Ireland-focused source, especially when searching for remote roles.
3. Search related titles instead of only “Data Analyst” and “Data Engineer.”
4. Verify each promising vacancy on the employer’s website.
5. Track company, title, source and application link to identify repeated listings.

## What I learned

This project gave me much more SQL practice than simply following small examples.

At first, some queries looked correct but gave results that did not make sense. I had to go back, check the counts, inspect the CTEs separately and change parts of the logic. Sometimes I checked the same data several times before the final query worked.

Through that process, I became more comfortable with:

- Organising a SQL project in VS Code
- Connecting VS Code to PostgreSQL
- Breaking a large question into smaller CTEs
- Building a skill matrix across different job roles
- Calculating totals, percentages with window functions
- Classifying job titles with text patterns
- Checking totals before trusting percentages
- Investigating strange results instead of ignoring them

The main lesson was simple: getting a query to run is not the same as getting the right answer. I need to understand the result and check whether it makes sense.

## Conclusions

For me, Data Analyst looks like the more accessible first path in Ireland because it had more openings and a smaller technical stack.

Data Engineering is still attractive. It had a better remote share and stronger salary results in the global data.

The skill results showed a practical route between the two careers. SQL and Python support both, while analyst roles placed more emphasis on Excel, reporting and BI tools. Engineer roles moved further into cloud platforms, pipelines and big-data tools. Based on this, my plan is to become job-ready for Data Analyst work first and then add engineering skills through larger, end-to-end projects.

My next steps would be:

1. Strengthen SQL, advanced Excel and Tableau while improving the reliability and automation of my Power BI work.

2. Use Python and Git in complete analysis projects, not only in separate exercises.

3. Rebuild a Fabric-style data workflow independently, then gradually add cloud and pipeline tools.

4. Search beyond exact junior titles, focus mainly on Dublin and verify promising vacancies on employer websites.

At this point, I do not need to choose one path permanently. Starting in analysis can help me build business understanding and practical experience, while SQL, Python and pipeline projects can gradually move me towards Data Engineering.

### Limitations

- The dataset covers one period, so it is a snapshot rather than the current job market.
- The records are job postings, not confirmed unique vacancies. The same role may appear on several websites or be reposted at a later date.
- A skill mentioned in a posting may be optional rather than required.
- My early-career groups were based on words in job titles, so some suitable jobs may have been missed.
- Employer and source information was not always reliable, and recruiters or company-name variations can also affect employer counts.
- Irish salary data was very limited. Only 18 Data Analyst and 9 Data Engineer postings included salary information. Global salary figures should not be treated as Irish benchmarks. So this analysis didn't focus on salary.

## Repository structure

    .
    ├── README.md
    ├── assets/
    │   ├── 01_opportunity_location.png
    │   ├── 02_hiring_seasonality.png
    │   ├── 03_skill_matrix.png
    │   └── 04_job_sources.png
    ├── make_visualizations.py
    └── sql/
        ├── 0.1_general_checks.sql
        ├── 0.2_role_volume_and_salary.sql
        ├── 1_irish_job_location.sql
        ├── 2_da_de_hiring_seasonality.sql
        ├── 3.1_da_de_skill_matrix.sql
        ├── 3.2_early_vs_senior_skill_gap.sql
        ├── 4_da_de_target_employers.sql
        └── 5_da_de_job_sources.sql

If I continue this project, I would like to add another year of data, remove duplicate postings and manually check the highest-volume employers. That would make the results more reliable and easier to compare over time.
