-- Kingston Building Permits: SQL questions
-- Data: City of Kingston Open Data, building permits

-- Q1a: How many permits in total?
SELECT COUNT(*) FROM permits;
-- Finding: 3,963 permits.

-- Q1b: How many permits in each status?
SELECT STATUS, COUNT(*) AS num_permits
FROM permits
GROUP BY STATUS
ORDER BY num_permits DESC;
-- Finding: 2,118 still open (Issued), 1,845 Closed. About half are still open.

-- Q2: Count and dollar value by type of work
SELECT TYPE_OF_WORK,
       COUNT(*) AS num_permits,
       ROUND(SUM(TOTALVALUATION), 0) AS total_value,
       ROUND(AVG(TOTALVALUATION), 0) AS avg_value
FROM permits
GROUP BY TYPE_OF_WORK
ORDER BY num_permits DESC;
-- Finding: Renovations are the most common (1,324 permits),
-- but new construction is worth the most (about $1.48 billion from 396 permits).