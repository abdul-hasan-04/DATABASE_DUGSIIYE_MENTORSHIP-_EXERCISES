SELECT COUNT(*) AS Total_Students FROM score
SELECT MAX(score) AS Highest_Score, MIN(score) AS Lowest_Score FROM score
SELECT SUBSTRING_INDEX(email,'@',-1) as domain, COUNT(*) As Std_PerDomain FROM score GROUP BY domain
SELECT name, SUBSTRING_INDEX(email,'@', -1) AS Domain, AVG(score) AS Average_Score FROM score GROUP BY Domain