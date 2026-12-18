-- join both tables
select  * from deliveries join couriers on courier_id = couriers.id;

select  name,order_reference,deliveries.description,amount,status,delivery_date from deliveries join couriers on courier_id = couriers.id;

-- show couriers whith count of there delivries

select  name, count(deliveries.id) as totalDelevries from couriers left join deliveries on courier_id = couriers.id group by couriers.id, name;

-- show couriers who didn't have any deliveries
select  name from couriers left join deliveries on courier_id = couriers.id where deliveries.id is null ;


-- show total amount by couriers
select  name, sum(amount) as totalAmount from deliveries join couriers on courier_id = couriers.id group by courier_id ;


-- show couriers whith count of there delivered delivries

select  name, count(deliveries.id) as totalDelevries from couriers left join deliveries on courier_id = couriers.id and status = 'delivered' group by couriers.id, name;


-- show couriers with more then 5000 in there totale delivries

select  name, sum(amount) as totalAmount from deliveries join couriers on courier_id = couriers.id group by courier_id having totalAmount>5000 ;


-- show the month with the highest amount:
select 
    DATE_FORMAT(delivery_date, '%Y-%m') AS delivery_month,
    SUM(amount) AS total_amount
from deliveries
group by delivery_month
ORDER BY total_amount DESC
LIMIT 1;

--  SHOW DELIVRIS WITH AMOUNT BIGGER THEN THE AVG

select  * from deliveries where amount > (SELECT AVG(amount) FROM deliveries);

-- COMPARING 2 DATES
SELECT 
    DATE_FORMAT(delivery_date, '%Y-%m') AS delivery_month,
    COUNT(*) AS total_deliveries,
    SUM(amount) AS total_amount
FROM deliveries
WHERE DATE_FORMAT(delivery_date, '%Y-%m') IN ('2026-05', '2026-06')
GROUP BY delivery_month
ORDER BY delivery_month;