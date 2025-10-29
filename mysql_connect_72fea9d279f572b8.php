<?php
/**
 * PHP Script to Connect to MySQL Database
 * 
 * This script demonstrates various methods to connect to a MySQL database:
 * 1. Using MySQLi (Procedural)
 * 2. Using MySQLi (Object-Oriented)
 * 3. Using PDO
 */

// Database configuration
$host = 'localhost';        // Database host
$username = 'root';         // Database username
$password = '';             // Database password (empty by default)
$database = 'test';         // Database name

// Method 1: MySQLi Procedural
echo "Attempting connection using MySQLi Procedural...\n";
$connection = mysqli_connect($host, $username, $password, $database);

if (!$connection) {
    die("Connection failed: " . mysqli_connect_error() . "\n");
} else {
    echo "Connected successfully using MySQLi Procedural!\n";
    mysqli_close($connection);
}

// Method 2: MySQLi Object-Oriented
echo "Attempting connection using MySQLi Object-Oriented...\n";
$mysqli = new mysqli($host, $username, $password, $database);

if ($mysqli->connect_error) {
    die("Connection failed: " . $mysqli->connect_error . "\n");
} else {
    echo "Connected successfully using MySQLi Object-Oriented!\n";
    $mysqli->close();
}

// Method 3: PDO
echo "Attempting connection using PDO...\n";
try {
    $pdo = new PDO("mysql:host=$host;dbname=$database", $username, $password);
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connected successfully using PDO!\n";
} catch(PDOException $e) {
    echo "Connection failed: " . $e->getMessage() . "\n";
}

echo "Script execution completed.\n";
?>