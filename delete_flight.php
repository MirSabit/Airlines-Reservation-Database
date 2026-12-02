<?php
session_start();
if (!isset($_SESSION["user_id"])) {
    header("Location: login.php");
    exit;
}
require "db.php";

$id = $_POST["id"];

try {
    $conn->begin_transaction();

    $stmt = $conn->prepare("DELETE FROM payments WHERE booking_id IN (SELECT booking_id FROM bookings WHERE flight_id = ?)");
    $stmt->bind_param("i", $id);
    $stmt->execute();

    $stmt = $conn->prepare("DELETE FROM bookings WHERE flight_id = ?");
    $stmt->bind_param("i", $id);
    $stmt->execute();

    $stmt = $conn->prepare("DELETE FROM flight_crew WHERE flight_id = ?");
    $stmt->bind_param("i", $id);
    $stmt->execute();

    $stmt = $conn->prepare("DELETE FROM flights WHERE flight_id = ?");
    $stmt->bind_param("i", $id);
    $stmt->execute();

    $conn->commit();
    header("Location: flights.php");
    exit;
} catch (mysqli_sql_exception $e) {
    $conn->rollback();
    echo "Could not delete flight. Error: " . $e->getMessage() . " <a href='flights.php'>Go back</a>";
}
?>
