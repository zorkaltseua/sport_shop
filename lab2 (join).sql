select * 
from zorkalceva_02272.order as o
JOIN zorkalceva_02272.shop as s
on s.shop_id = o.shop_id
JOIN zorkalceva_02272.client as c
on c.client_id = o.client_id;

select *
from zorkalceva_02272.orderprod as op
JOIN zorkalceva_02272.order as o
on o.order_id = op.order_id
JOIN zorkalceva_02272.products as p
on p.prod_id = op.prod_id;

select *
from zorkalceva_02272.products as p
JOIN zorkalceva_02272.brand as b
on b.brand_id = p.brand_id;