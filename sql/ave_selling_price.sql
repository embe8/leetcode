# Average selling price problem in leetcode problem no. 1251
# Coalesce is used for null values -> 0 (returns first non-null value)
# Coalesce needs two arguments so COALESCE((), 0) returns 0 if null
# then round outer = ROUND(COALESCE((), 0), 2) means round to 2 decimal places
SELECT 
    p.product_id,
    ROUND(
        COALESCE(SUM(u.units * p.price) / SUM(u.units), 0), 
        2
    ) AS average_price
FROM Prices p
LEFT JOIN UnitsSold u
    ON p.product_id = u.product_id
    AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY p.product_id;
