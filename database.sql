-- create database
CREATE DATABASE IF NOT EXISTS delivery_service;


-- create tables couriers and deliveries 

use delivery_service;

create  table couriers (
    id int auto_increment primary key ,
    name varchar(50) not null ,
    phone varchar(15) not null ,
    vehicle_type enum('moto','car') not null ,
    description text);

     CREATE TABLE deliveries(
        id int auto_increment PRIMARY KEY,
        order_reference VARCHAR(50) NOT null,
        description TEXT NOT null,
        amount DECIMAL(8,2) NOT NULL CHECK(amount>0),
        status enum('pending','delivered') DEFAULT 'pending' NOT NULL,
        delivery_date DATE  not null,
        courier_id int not null ,
        FOREIGN KEY (courier_id) REFERENCES couriers(id)
     );

-- insert data in tables
     INSERT INTO couriers  VALUES
        (1,'abdellah','0623423490','car','new here!'),
        (2,'hamza','0623423430','moto','new here!'),
        (3,'kahlid','0623423690','car','new here!'),
        (4,'ayman','0623423480','moto','new here!'),
        (5,'achraf','0623679490','car','new here!'),
        (6,'housni','0623445490','moto','new here!');




                INSERT INTO deliveries (order_reference, description, amount, status, delivery_date, courier_id) VALUES
        ('CMD-2026-0001', 'produite 01', 420.00, 'delivered', '2026-1-02', 1),
        ('CMD-2026-0002', 'produite 02', 230.00, 'delivered', '2026-1-02', 2),
        ('CMD-2026-0003', 'produite 03', 234.00, 'delivered', '2026-2-02', 3),
        ('CMD-2026-0004', 'produite 04', 563.00, 'delivered', '2026-2-02', 4),
        ('CMD-2026-0005', 'produite 05', 432.00, 'delivered', '2026-2-02', 5),
        ('CMD-2026-0006', 'produite 06', 44.00, 'delivered', '2026-2-02', 6),
        ('CMD-2026-0007', 'produite 07', 430.00, 'delivered', '2026-3-02', 2),
        ('CMD-2026-0008', 'produite 08', 420.00, 'delivered', '2026-4-02', 3),
        ('CMD-2026-0010', 'produite 10', 454.00, 'delivered', '2026-4-02', 5),
        ('CMD-2026-0011', 'produite 11', 442.00, 'delivered', '2026-4-02', 5),
        ('CMD-2026-0012', 'produite 12', 567.00, 'delivered', '2026-5-02', 4),
        ('CMD-2026-0013', 'produite 13', 34.00, 'delivered', '2026-5-02', 1),
        ('CMD-2026-0014', 'produite 14', 320.00, 'delivered', '2026-5-02', 3),
        ('CMD-2026-0015', 'produite 15', 620.00, 'delivered', '2026-6-02', 2),
        ('CMD-2026-0016', 'produite 16', 460.00, 'delivered', '2026-6-02', 2),
        ('CMD-2026-0017', 'produite 17', 840.00, 'delivered', '2026-6-02', 5),
        ('CMD-2026-0018', 'produite 18', 940.00, 'delivered', '2026-7-03', 6),
        ('CMD-2026-0019', 'produite 19', 120.00, 'delivered', '2026-7-03', 6),
        ('CMD-2026-0020', 'produite 20', 210.00, 'delivered', '2026-8-03', 1),
        ('CMD-2026-0021', 'produite 21', 320.00, 'delivered', '2026-8-03', 1),
        ('CMD-2026-0022', 'produite 22', 440.00, 'delivered', '2026-9-03', 1),
        ('CMD-2026-0023', 'produite 23', 570.00, 'delivered', '2026-10-03', 6),
        ('CMD-2026-0024', 'produite 24', 1000.00, 'delivered', '2026-10-03', 6),
        ('CMD-2026-0025', 'produite 25', 880.00, 'delivered', '2026-11-03', 1),
        ('CMD-2026-0026', 'produite 26', 345.00, 'delivered', '2026-11-03', 6),
        ('CMD-2026-0027', 'produite 27', 200.00, 'delivered', '2026-11-03', 2),
        ('CMD-2026-0028', 'produite 28', 110.00, 'delivered', '2026-12-03', 2),
        ('CMD-2026-0029', 'produite 29', 980.00, 'delivered', '2026-12-03', 6),
        ('CMD-2026-0030', 'produite 30', 345.00, 'delivered', '2026-12-03', 3);




        -- update and delete from tables rows

update deliveries set description='produite 40', amount = 100, status= 'pending', delivery_date='2026-10-03', courier_id =6
where id = 1;

delete from  deliveries where id in (2,3,4,5,6,7,8,9,10);



select * from couriers;
select  * from deliveries;