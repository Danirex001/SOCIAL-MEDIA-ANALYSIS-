SELECT * FROM med;
--check the columns 
SELECT column_name ,data_type 
FROM information_schema.columns
WHERE table_name = 'med';
-- convert the postdate "text" to a date
ALTER TABLE med 
ALTER COLUMN "PostDate"
TYPE date
USING "PostDate"::Date;
-- The best time to post espercially day of the week we will use the engagement
SELECT 
TO_CHAR("PostDate",'MONTH') AS month,
sum(engagement) AS summed
FROM 
med
GROUP BY month
ORDER BY summed DESC
LIMIT 5;
-- engagement based on users and year
SELECT 
EXTRACT(YEAR FROM "PostDate") AS "YEAR",
"Username",
SUM(engagement) AS top_engagement,
DENSE_RANK() OVER (PARTITION BY EXTRACT(YEAR FROM "PostDate") ORDER BY SUM(engagement) DESC)
FROM 
med
GROUP BY "YEAR","Username"
ORDER BY "YEAR" ASC,top_engagement DESC ;
--yoy percentage change by engagement
SELECT 
"year",
current_engagement,
previous_engagement,
current_engagement - previous_engagement AS year_change,
ROUND((current_engagement-previous_engagement) *100.0/NULLIF (previous_engagement,0),1 
 ) AS year_percentage
FROM(
SELECT 
	EXTRACT(YEAR FROM "PostDate") AS "year",
	SUM(engagement) AS current_engagement,
	Lag(sum(engagement)) OVER (
		ORDER BY EXTRACT(YEAR FROM "PostDate")) AS previous_engagement
	FROM med 
	GROUP BY "year" 
) AS yearly_data
ORDER BY "year";
--3 month rolling averages with
WITH averages AS (
SELECT 
EXTRACT(MONTH FROM "PostDate") AS month,
SUM(engagement) AS monthly_engagement 
FROM 
med 
GROUP BY month
)
SELECT 
*,
ROUND(AVG(monthly_engagement) OVER (ORDER BY month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2)
FROM averages;
--RFM analysis3
WITH rfm_base AS ( 
SELECT 
	"UserID",
	--Recency : days since last activity 
	CURRENT_DATE - MAX("PostDate"::date) as recency, 
	--frequency : total number of activities
	COUNT(*) AS frequency,
	-- Monetary : engagement score
	SUM(
		COALESCE("Likes",0)*1+
		COALESCE("Comments",0)*2+
		COALESCE("Shares",0)*3
		) AS monetary 
	FROM med 
	GROUP BY "UserID"
)
,rfm_scores AS (
	SELECT 
		"UserID",
		"recency",
		"frequency",
		"monetary",
		NTILE(3) OVER (ORDER BY recency ASC) as r_score,
		NTILE(3) OVER (ORDER BY frequency DESC) as f_score,
		NTILE(3) OVER (ORDER BY monetary DESC)  as m_score
		FROM 
		rfm_base
)
SELECT 
* 
FROM rfm_scores;
--cohort analysis

	SELECT * FROM med;