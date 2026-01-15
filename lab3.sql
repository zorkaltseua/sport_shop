SELECT 
    s.shop_id,
    s.address,
    s.store_area_sqm,
    s.rating
FROM zorkalceva_02272.shop s
WHERE s.store_area_sqm IS NOT NULL
ORDER BY s.store_area_sqm ASC;


explain analyze
SELECT * FROM zorkalceva_02272.client c
Join zorkalceva_02272.order o
on o.client_id = c.client_id
where o.issue > '2024-09-24'

ORDER BY c.client_id ASC;
