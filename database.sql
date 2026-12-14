-- create database
CREATE DATABASE IF NOT EXISTS delivery_service;


-- create table 

use delivery_service;

create  table couriers (
    id int auto_increment primary key ,
    name varchar(50) not null ,
    phone varchar(15) not null ,
    vehicle_type enum('moto','car') not null ,
    description text);