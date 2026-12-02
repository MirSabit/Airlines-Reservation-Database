<?php
session_start();
if (!isset($_SESSION["user_id"])) {
    header("Location: login.php");
    exit;
}
require "db.php";

$id = $_GET["id"];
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

    $stmt = $conn->prepare("UPDATE flights SET flight_number = ?, departure_airport_id = ?, arrival_airport_id = ?, aircraft_id = ?, departure_time = ?, arrival_time = ?, flight_status = ?, base_fare = ? WHERE flight_id = ?");
    $stmt->bind_param("siiisssdi", $flight_number, $departure_airport_id, $arrival_airport_id, $aircraft_id, $departure_time, $arrival_time, $flight_status, $base_fare, $id);

    try {
        $stmt->execute();
        header("Location: flights.php");
        exit;
    } catch (mysqli_sql_exception $e) {
        $message = "Could not update flight. Check that the flight number is not used by another flight, the airport and aircraft IDs exist, the two airports are different and arrival is after departure. Error: " . $e->getMessage();
    }
}

$stmt = $conn->prepare("SELECT * FROM flights WHERE flight_id = ?");
$stmt->bind_param("i", $id);
$stmt->execute();
$flight = $stmt->get_result()->fetch_assoc();

if (!$flight) {
    header("Location: flights.php");
    exit;
}

$statuses = ["Scheduled", "On Time", "Delayed", "Departed", "Arrived", "Cancelled"];
?>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Flight</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h2>Edit Flight</h2>
    <p><?php echo $message; ?></p>
    <form method="post">
        Flight Number: <input type="text" name="flight_number" value="<?php echo htmlspecialchars($flight["flight_number"]); ?>" required><br><br>
        Departure Airport ID: <input type="text" inputmode="numeric" pattern="[0-9]+" title="Enter a whole number" name="departure_airport_id" value="<?php echo $flight["departure_airport_id"]; ?>" required><br><br>
        Arrival Airport ID: <input type="text" inputmode="numeric" pattern="[0-9]+" title="Enter a whole number" name="arrival_airport_id" value="<?php echo $flight["arrival_airport_id"]; ?>" required><br><br>
        Aircraft ID: <input type="text" inputmode="numeric" pattern="[0-9]+" title="Enter a whole number" name="aircraft_id" value="<?php echo $flight["aircraft_id"]; ?>" required><br><br>
        Departure Time: <input type="datetime-local" name="departure_time" value="<?php echo date("Y-m-d\TH:i", strtotime($flight["departure_time"])); ?>" required><br><br>
        Arrival Time: <input type="datetime-local" name="arrival_time" value="<?php echo date("Y-m-d\TH:i", strtotime($flight["arrival_time"])); ?>" required><br><br>
        Status:
        <select name="flight_status">
            <?php foreach ($statuses as $s) { ?>
            <option <?php if ($s == $flight["flight_status"]) echo "selected"; ?>><?php echo $s; ?></option>
            <?php } ?>
        </select><br><br>
        Base Fare: <input type="text" inputmode="decimal" pattern="[0-9]+(\.[0-9]{1,2})?" title="Enter an amount like 9500 or 9500.50" name="base_fare" value="<?php echo $flight["base_fare"]; ?>" required><br><br>
        <button type="submit">Update</button>
        <a href="flights.php">Cancel</a>
    </form>
</body>
</html>
