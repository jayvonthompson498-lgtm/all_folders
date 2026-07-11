/*
What are the most in-demand skills for data analysts?
- Join job postings to inner join table similar to query 2
- Identify the top 5 in-demand skills for a data analyst
- Focus on all job postings
- Why? Retrieves the top 5 skills with the highest demand in job market,
providing insights in the most valuable skills for job seekers
*/

Select 
    skills,
    count (skills_job_dim) as demand_count
From job_postings_fact
Inner Join skills_job_dim On job_postings_fact.job_id = skills_job_dim.job_id
Inner Join skills_dim On skills_job_dim.skill_id = skills_dim.skill_id
Where job_title_short = 'Data Analyst' And job_location = 'New York'
Group By skills
Order By demand_count desc
limit 5
