
/* Given a table of candidates and their skills, you're tasked with finding the candidates best suited for an open Data Science job. You want to find candidates who are proficient in Python, Tableau, and PostgreSQL.

Write a query to list the candidates who possess all of the required skills for the job. Sort the output by candidate ID in ascending order.

Assumption:

There are no duplicates in the candidates table.
candidates Table:
Column Name	Type
candidate_id	integer
skill	varchar
candidates Example Input:
candidate_id	skill
123	Python
123	Tableau
123	PostgreSQL
234	R
234	PowerBI
234	SQL Server
345	Python
345	Tableau

Example Output:
candidate_id
123
*/

------ SOLUTION 
-- Method - 1
WITH candidate_Qualified_skills AS (
SELECT candidate_id, COUNT(*) as cnt
FROM candidates
WHERE skill IN ("Python", "Tableau", "PostgreSQL")
GROUP BY candidate_id
HAVING cnt = 3
ORDER BY candidate_id ASC
)

select candidate_id
FROM candidate_Qualified_skills

-- Method - 2

SELECT candidate_id
FROM (
SELECT candidate_id,  COUNT(*) as cnt 
FROM candidates
WHERE skill IN ("Python", "Tableau", "PostgreSQL") 
GROUP BY candidate_id
ORDER BY candidate_id ASC
) as t
where cnt = 3 

-- Method - 3
SELECT candidate_id
FROM candidates
WHERE SKILL IN ("Python", "Tableau", "PostgreSQL")
GROUP BY candidate_id
HAVING COUNT(*) = 3 
ORDER BY candidate_id ASC
