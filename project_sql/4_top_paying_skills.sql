/* 
What are the top skills based on salary?
- Look at the average salary associated with each skill for Data Analyst positions
- Focuses on roles with specified salaries, regarding of New York
- Why? It reveals how different skills impact salary levels for Data Analysts and helps identify the most financially rewarding skills to acquire or improve
*/

Select 
    skills,
    round (avg (salary_year_avg),2) as avg_salary
From job_postings_fact
Inner Join skills_job_dim On job_postings_fact.job_id = skills_job_dim.job_id
Inner Join skills_dim On skills_job_dim.skill_id = skills_dim.skill_id
Where job_title_short = 'Data Analyst' And salary_year_avg is not NULL And job_location = 'New York'
Group By skills
Order By avg_salary desc
limit 25
