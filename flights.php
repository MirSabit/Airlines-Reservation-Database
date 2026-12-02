<?php
session_start();
if (!isset($_SESSION["user_id"])) {
    header("Location: login.php");
    exit;
}
require "db.php";

$result = $conn->query("SELECT * FROM flights");
?>
<!DOCTYPE html>
<html>
<head>
    <title>Flight Management</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h2>Flight Management</h2>
    <p>Welcome, <?php echo htmlspecialchars($_SESSION["username"]); ?> | <a href="logout.php">Logout</a></p>
    <p><a href="add_flight.php">Add New Flight</a></p>

    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th>
            <th>Flight Number</th>
            <th>From (Airport ID)</th>
            <th>To (Airport ID)</th>
            <th>Aircraft ID</th>
            <th>Departure</th>
            <th>Arrival</th>
            <th>Status</th>
            <th>Base Fare</th>
            <th>Actions</th>
        </tr>
        <?php while ($row = $result->fetch_assoc()) { ?>
        <tr>
            <td><?php echo $row["flight_id"]; ?></td>
            <td><?php echo htmlspecialchars($row["flight_number"]); ?></td>
            <td><?php echo $row["departure_airport_id"]; ?></td>
            <td><?php echo $row["arrival_airport_id"]; ?></td>
            <td><?php echo $row["aircraft_id"]; ?></td>
            <td><?php echo $row["departure_time"]; ?></td>
            <td><?php echo $row["arrival_time"]; ?></td>
            <td><?php echo $row["flight_status"]; ?></td>
            <td><?php echo $row["base_fare"]; ?></td>
            <td>
                <a href="edit_flight.php?id=<?php echo $row["flight_id"]; ?>">Edit</a>
                <form method="post" action="delete_flight.php" style="display:inline" onsubmit="return confirm('Delete this flight?');">
                    <input type="hidden" name="id" value="<?php echo $row["flight_id"]; ?>">
                    <button type="submit">Delete</button>
                </form>
            </td>
        </tr>
        <?php } ?>
    </table>
</body>
</html>
