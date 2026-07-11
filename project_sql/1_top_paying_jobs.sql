/*
Question: What are the top-paying data analyst jobs?
- Identify the top 10 highest-paying Data Analyst roles that are available in New York
- Focuses on job postings with specified slaaries (remove nulls)
Bonus: Include company names of the top 10 roles
- Why? Highlight the top-paying opportunities for Data Analysts, offering insights into employment opportunities 
*/

Select
    job_id,
    company_dim.name as company_name,
    job_title_short,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
From job_postings_fact
Left Join company_dim On job_postings_fact.company_id = company_dim.company_id
Where 
    job_title_short = 'Data Analyst' And 
    job_location = 'New York' And
    salary_year_avg is not NULL 
Order By salary_year_avg DESC
Limit 10
