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
     )