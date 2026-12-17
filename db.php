<?php
$dsn="mysql:host=127.0.0.1;dbname=delivery_service;charset=utf8mb4"; //DATA SOURCE NAME 
$user = "iken"; //CONECTED USER
$pass = "sa1234"; //USER PASSWORD


try {
    $db = new PDO($dsn, $user, $pass, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION
    ]);
    echo "you are connected";
} catch (\Throwable $th) {
    echo "ur not connected: " . $th->getMessage();
}