<?php

$type = 'mysql';        // Type of database
$server = 'localhost';  // Server the database is on
$db = 'cf';             // Name of the database
$port = '3306';         // Port (3306 for XAMPP)
$charset = 'utf8mb4';   // UTF-8 encoding

$username = 'root';     // Enter your username here
$password = '';         // Enter your password here

$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

// DO NOT CHANGE ANYTHING BENEATH THIS LINE

$dsn = "$type:host=$server;dbname=$db;port=$port;charset=$charset";

try {
    $pdo = new PDO($dsn, $username, $password, $options);
} catch (PDOException $e) {
    throw new PDOException($e->getMessage(), (int)$e->getCode());
}