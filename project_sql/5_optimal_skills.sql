/*
What are the most optimal skills to learn (aka it’s in high demand and a high-paying skill) for a data analyst?
- Identify skills in high demand and associated with high average salaries for Data Analyst roles
- Concentrates on remote positions with specified salaries
- Why? Targets skills that offer job security (high demand) and financial benefits (high salaries), offering strategic insights for career development in data analysis
*/

With skills_demand as (
    Select 
        skills_dim.skill_id,
        skills_dim.skills,
        count (skills_job_dim) as demand_count
    From job_postings_fact
    Inner Join skills_job_dim On job_postings_fact.job_id = skills_job_dim.job_id
    Inner Join skills_dim On skills_job_dim.skill_id = skills_dim.skill_id
    Where job_title_short = 'Data Analyst' And job_location = 'New York' And salary_year_avg is not NULL
    Group By skills_dim.skill_id
), average_salary as (
    Select 
        skills_job_dim.skill_id,
        round (avg (salary_year_avg),2) as avg_salary
    From job_postings_fact
    Inner Join skills_job_dim On job_postings_fact.job_id = skills_job_dim.job_id
    Inner Join skills_dim On skills_job_dim.skill_id = skills_dim.skill_id
    Where job_title_short = 'Data Analyst' And salary_year_avg is not NULL And job_location = 'New York'
    Group By skills_job_dim.skill_id
)

Select 
    skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    avg_salary
From skills_demand
Inner Join average_salary On skills_demand.skill_id = average_salary.skill_id
Order By demand_count desc, avg_salary desc
