WITH t1 as (
	SELECT * FROM bike_share_yr_0
	UNION ALL
	SELECT * FROM bike_share_yr_1
	)
SELECT dteday, season, weekday, hr, rider_type, price, riders, COGS, riders*price as revenue, riders*price - COGS AS profit
FROM t1
LEFT JOIN cost_table ct
ON t1.yr = ct.yr