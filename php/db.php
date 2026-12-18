
<?php
$host = "localhost";
$dbname = "delivery_service";
$username = "root";
$password = "root_secret_123";
try {
    $conn = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $username,$password );
    $conn->setAttribute(
        PDO::ATTR_ERRMODE,
        PDO::ERRMODE_EXCEPTION
    );
} catch (PDOException $e) {
    die("Erreur de connexion : " . $e->getMessage());
}
?>
