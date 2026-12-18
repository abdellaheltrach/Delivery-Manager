CREATE DATABASE IF NOT EXISTS delivery_service;
 
-- create tables couriers and deliveries
 
use delivery_service;
 
create  table couriers (
    id int auto_increment primary key,
    name varchar(50) not null unique,
    phone varchar(15) not null,
    vehicle_type enum('motorcycle','car') not null,
    description text
);
 
CREATE TABLE deliveries(
    id int auto_increment PRIMARY KEY,
    order_reference VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    amount DECIMAL(8,2) NOT NULL CHECK(amount>0),
    status enum('pending','delivered') DEFAULT 'pending' NOT NULL,
    delivery_date DATE NOT NULL,
    courier_id int NOT NULL,
    FOREIGN KEY (courier_id) REFERENCES couriers(id)
);
 
-- insert data in tables
     INSERT INTO couriers  VALUES
        (1,'abdellah eltrach','0623423490','car','new here!'),
        (2,'hamza elfssioui','0623423430','motorcycle','new here!'),
        (3,'kahlid bouanani','0623423690','car','new here!'),
        (4,'ayman laoudi','0623423480','motorcycle','new here!'),
        (5,'achraf ghani','0623679490','car','new here!'),
        (6,'housni ouchad','0623445490','motorcycle','new here!'),
        (7,'nidal bari','0623423490','car','new here!');


INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id) VALUES
    ('CMD-2026-0001', 'produit 01', 420.00, 'delivered', '2026-01-02', 1),
    ('CMD-2026-0002', 'produit 02', 230.00, 'delivered', '2026-01-15', 2),
    ('CMD-2026-0003', 'produit 03', 234.00, 'delivered', '2026-02-02', 3),
    ('CMD-2026-0004', 'produit 04', 563.00, 'pending', '2026-02-09', 4),
    ('CMD-2026-0005', 'produit 05', 432.00, 'pending', '2026-02-17', 5),
    ('CMD-2026-0006', 'produit 06', 44.00, 'delivered', '2026-02-25', 6),
    ('CMD-2026-0007', 'produit 07', 430.00, 'delivered', '2026-03-02', 2),
    ('CMD-2026-0008', 'produit 08', 420.00, 'delivered', '2026-04-02', 3),
    ('CMD-2026-0009', 'produit 09', 380.00, 'delivered', '2026-04-08', 6),
    ('CMD-2026-0010', 'produit 10', 454.00, 'pending', '2026-04-14', 5),
    ('CMD-2026-0011', 'produit 11', 442.00, 'delivered', '2026-04-23', 5),
    ('CMD-2026-0012', 'produit 12', 567.00, 'delivered', '2026-05-02', 4),
    ('CMD-2026-0013', 'produit 13', 34.00, 'delivered', '2026-05-12', 1),
    ('CMD-2026-0014', 'produit 14', 320.00, 'pending', '2026-05-21', 3),
    ('CMD-2026-0015', 'produit 15', 620.00, 'delivered', '2026-06-02', 2),
    ('CMD-2026-0016', 'produit 16', 460.00, 'delivered', '2026-06-11', 2),
    ('CMD-2026-0017', 'produit 17', 840.00, 'delivered', '2026-06-24', 5),
    ('CMD-2026-0018', 'produit 18', 940.00, 'delivered', '2026-07-03', 6),
    ('CMD-2026-0019', 'produit 19', 120.00, 'delivered', '2026-07-19', 6),
    ('CMD-2026-0020', 'produit 20', 210.00, 'delivered', '2026-08-03', 1),
    ('CMD-2026-0021', 'produit 21', 320.00, 'pending', '2026-08-20', 1),
    ('CMD-2026-0022', 'produit 22', 440.00, 'delivered', '2026-09-03', 1),
    ('CMD-2026-0023', 'produit 23', 570.00, 'delivered', '2026-10-03', 6),
    ('CMD-2026-0024', 'produit 24', 1000.00, 'pending', '2026-10-17', 6),
    ('CMD-2026-0025', 'produit 25', 880.00, 'delivered', '2026-11-03', 1),
    ('CMD-2026-0026', 'produit 26', 345.00, 'delivered', '2026-11-10', 6),
    ('CMD-2026-0027', 'produit 27', 200.00, 'pending', '2026-11-24', 2),
    ('CMD-2026-0028', 'produit 28', 110.00, 'delivered', '2026-12-03', 2),
    ('CMD-2026-0029', 'produit 29', 980.00, 'pending', '2026-12-08', 6),
    ('CMD-2026-0030', 'produit 30', 345.00, 'delivered', '2026-12-10', 3),
    ('CMD-2026-0031', 'produit 31', 275.00, 'delivered', '2026-12-12', 4);
 
-- update and delete from tables rows
 
update deliveries set status = 'delivered' where id = 4;
 
delete from deliveries where id = 9;
 
 
-- show tables data
select * from couriers;
select * from deliveries;
 
-- show pending deliveries or delivered
select * from deliveries where status = 'pending';
select * from deliveries where status = 'delivered';
 
 
-- show only deliveries that amount bigger than 500 dh
 
select * from deliveries where amount > 500;
 
-- show only deliveries between '2026-05-01' and '2026-05-31'
select * from deliveries where delivery_date BETWEEN '2026-05-01' and '2026-05-31';
 
 
-- find deliveries of a courier
SELECT * FROM deliveries WHERE courier_id = 2;
 
-- find deliveries where description contains a word
SELECT * FROM deliveries WHERE description LIKE '%1_';
 
 
-- show deliveries ordered by date or by amount
SELECT * FROM deliveries ORDER BY delivery_date DESC;
SELECT * FROM deliveries ORDER BY amount DESC;
 
-- show the 5 deliveries with the highest amounts
SELECT * FROM deliveries ORDER BY amount DESC LIMIT 5;
 
-- show the last 10 deliveries
SELECT * FROM deliveries ORDER BY id DESC LIMIT 10;
 
 
-- calculations:
 
-- calculate sum
select SUM(amount) as totalAmount FROM deliveries;
 
-- calculate sum of delivered
select SUM(amount) as totalDeliveredAmount FROM deliveries where status = 'delivered';
 
-- calculate sum of pending
select SUM(amount) as totalPendingAmount FROM deliveries where status = 'pending';
 
-- calculate count deliveries
select COUNT(*) as totalDeliveries FROM deliveries;
 
-- calculate average
select AVG(amount) as avrAmount FROM deliveries;
 
-- show the delivery with highest price
select * from deliveries order BY amount DESC LIMIT 1;
 
-- show the delivery with lowest price
select * from deliveries order BY amount ASC LIMIT 1;
 
 
-- total amount of delivered deliveries during a specific month (ex: May 2026)
SELECT SUM(amount) AS monthly_delivered_amount
FROM deliveries
WHERE status = 'delivered'
  AND delivery_date BETWEEN '2026-05-01' AND '2026-05-31';
 
-- total number of delivered deliveries during a specific month (ex: May 2026)
SELECT COUNT(*) AS monthly_delivered_count
FROM deliveries
WHERE status = 'delivered'
  AND delivery_date BETWEEN '2026-05-01' AND '2026-05-31';