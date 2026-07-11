/*
Question: What skills are required for the top-paying data analyst jobs?
- Use the top 10 highest_paying Data Analyst jobs from the first query
- Add the specific skills required for these roles
- Why? It provides a detailed look at which high-paying jobs demand certian skiiils,
    helping job seekers understand which skills to develop that align with top salaries
*/

With top_paying_jobs as (
    Select
        job_id,
        company_dim.name as company_name,
        job_title_short,
        salary_year_avg
    From job_postings_fact
    Left Join company_dim On job_postings_fact.company_id = company_dim.company_id
    Where 
        job_title_short = 'Data Analyst' And 
        job_location = 'New York' And
        salary_year_avg is not NULL 
    Order By salary_year_avg DESC
    Limit 10
    )

Select 
top_paying_jobs.*,
skills
From top_paying_jobs
Inner Join skills_job_dim On top_paying_jobs.job_id = skills_job_dim.job_id
Inner Join skills_dim On skills_job_dim.skill_id = skills_dim.skill_id
Order By salary_year_avg desc
