<?php
session_start();
if (!isset($_SESSION["user_id"])) {
    header("Location: login.php");
    exit;
}
require "db.php";

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $flight_number = $_POST["flight_number"];
    $departure_airport_id = $_POST["departure_airport_id"];
    $arrival_airport_id = $_POST["arrival_airport_id"];
    $aircraft_id = $_POST["aircraft_id"];
    $departure_time = date("Y-m-d H:i:s", strtotime($_POST["departure_time"]));
    $arrival_time = date("Y-m-d H:i:s", strtotime($_POST["arrival_time"]));
    $flight_status = $_POST["flight_status"];
    $base_fare = $_POST["base_fare"];

    $flight_id = $conn->query("SELECT IFNULL(MAX(flight_id), 0) + 1 AS next_id FROM flights")->fetch_assoc()["next_id"];

    $stmt = $conn->prepare("INSERT INTO flights (flight_id, flight_number, departure_airport_id, arrival_airport_id, aircraft_id, departure_time, arrival_time, flight_status, base_fare) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("isiiisssd", $flight_id, $flight_number, $departure_airport_id, $arrival_airport_id, $aircraft_id, $departure_time, $arrival_time, $flight_status, $base_fare);

    try {
        $stmt->execute();
        header("Location: flights.php");
        exit;
    } catch (mysqli_sql_exception $e) {
        $message = "Could not add flight. Check that the flight number is new, the airport and aircraft IDs exist, the two airports are different and arrival is after departure. Error: " . $e->getMessage();
    }
}
?>
<!DOCTYPE html>
<html>
<head>
    <title>Add Flight</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h2>Add New Flight</h2>
    <p><?php echo $message; ?></p>
    <form method="post">
        Flight Number: <input type="text" name="flight_number" required><br><br>
        Departure Airport ID: <input type="text" inputmode="numeric" pattern="[0-9]+" title="Enter a whole number" name="departure_airport_id" required><br><br>
        Arrival Airport ID: <input type="text" inputmode="numeric" pattern="[0-9]+" title="Enter a whole number" name="arrival_airport_id" required><br><br>
        Aircraft ID: <input type="text" inputmode="numeric" pattern="[0-9]+" title="Enter a whole number" name="aircraft_id" required><br><br>
        Departure Time: <input type="datetime-local" name="departure_time" required><br><br>
        Arrival Time: <input type="datetime-local" name="arrival_time" required><br><br>
        Status:
        <select name="flight_status">
            <option>Scheduled</option>
            <option>On Time</option>
            <option>Delayed</option>
            <option>Departed</option>
            <option>Arrived</option>
            <option>Cancelled</option>
        </select><br><br>
        Base Fare: <input type="text" inputmode="decimal" pattern="[0-9]+(\.[0-9]{1,2})?" title="Enter an amount like 9500 or 9500.50" name="base_fare" required><br><br>
        <button type="submit">Save</button>
        <a href="flights.php">Cancel</a>
    </form>
</body>
</html>
