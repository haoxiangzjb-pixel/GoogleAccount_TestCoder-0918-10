<?php
/**
 * PHP script to connect to a MySQL database
 */

// Database configuration
$host = 'localhost';      // Hostname of the MySQL server
$username = 'your_username';  // MySQL username
$password = 'your_password';  // MySQL password
$database = 'your_database';  // Database name
$port = 3306;              // Port number (default is 3306)

try {
    // Create a new PDO instance
    $pdo = new PDO("mysql:host=$host;port=$port;dbname=$database", $username, $password);
    
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    echo "Connected successfully to the database!\n";
    
    // Example: Perform a simple query
    $stmt = $pdo->query("SELECT VERSION() as version");
    $result = $stmt->fetch(PDO::FETCH_ASSOC);
    echo "MySQL Version: " . $result['version'] . "\n";
    
} catch(PDOException $e) {
    echo "Connection failed: " . $e->getMessage() . "\n";
}

// Alternative connection method using mysqli
echo "\n--- Using MySQLi ---\n";
$mysqli = new mysqli($host, $username, $password, $database, $port);

// Check connection
if ($mysqli->connect_error) {
    die("Connection failed: " . $mysqli->connect_error . "\n");
}
echo "Connected successfully using MySQLi!\n";
echo "MySQL Server Info: " . $mysqli->server_info . "\n";

// Close MySQLi connection
$mysqli->close();

// Close PDO connection
$pdo = null;
?>