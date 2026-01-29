<?php
// MySQL Database Connection Script

$host = 'localhost';
$dbname = 'your_database_name';
$username = 'your_username';
$password = 'your_password';

try {
    // Create PDO connection
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8", $username, $password);
    
    // Set error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    
    echo "Connected to MySQL database successfully!";
    
} catch (PDOException $e) {
    // Handle connection error
    die("Connection failed: " . $e->getMessage());
}

// Example: Insert data into a table
try {
    $sql = "INSERT INTO users (name, email) VALUES (:name, :email)";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([
        ':name' => 'John Doe',
        ':email' => 'john.doe@example.com'
    ]);
    
    echo "\nData inserted successfully!";
    
} catch (PDOException $e) {
    echo "\nInsert failed: " . $e->getMessage();
}

$pdo = null; // Close the connection
?>
