USE `airline_reservation`;

SELECT full_name AS PassengerName, nationality AS Nationality, phone_number AS PhoneNumber
FROM passengers;

SELECT f.flight_number AS FlightNumber,
       dep.airport_name AS DepartureAirport,
       arr.airport_name AS ArrivalAirport
FROM flights AS f
JOIN airports AS dep ON f.departure_airport_id = dep.airport_id
JOIN airports AS arr ON f.arrival_airport_id   = arr.airport_id
ORDER BY f.flight_number;

SELECT full_name AS PassengerName, email AS Email
FROM passengers
WHERE full_name LIKE '%Rahman%';

SELECT b.booking_id AS BookingID, p.full_name AS PassengerName,
       f.flight_number AS FlightNumber, b.booking_date AS BookingDate
FROM bookings AS b
JOIN passengers AS p ON b.passenger_id = p.passenger_id
JOIN flights    AS f ON b.flight_id    = f.flight_id
ORDER BY b.booking_date;

SELECT f.flight_number AS FlightNumber, a.model AS AircraftModel, a.seating_capacity AS SeatingCapacity
FROM flights AS f
JOIN aircraft AS a ON f.aircraft_id = a.aircraft_id
WHERE a.seating_capacity > (SELECT AVG(seating_capacity) FROM aircraft)
ORDER BY a.seating_capacity DESC;

SELECT ap.airport_id AS AirportID, ap.airport_name AS AirportName,
       COUNT(f.flight_id) AS TotalDepartingFlights
FROM airports AS ap
LEFT JOIN flights AS f ON f.departure_airport_id = ap.airport_id
GROUP BY ap.airport_id, ap.airport_name
ORDER BY TotalDepartingFlights DESC, ap.airport_name;

SELECT ap.airport_id AS AirportID, ap.airport_name AS AirportName,
       ROUND(AVG(a.seating_capacity), 2) AS AvgSeatingCapacity
FROM airports AS ap
JOIN flights  AS f ON f.departure_airport_id = ap.airport_id
JOIN aircraft AS a ON f.aircraft_id = a.aircraft_id
GROUP BY ap.airport_id, ap.airport_name
HAVING AVG(a.seating_capacity) > 200
ORDER BY AvgSeatingCapacity DESC;

SELECT model AS AircraftModel, manufacturer AS Manufacturer, seating_capacity AS SeatingCapacity
FROM aircraft
ORDER BY seating_capacity DESC;

SELECT p.full_name AS PassengerName, b.seat_number AS SeatNumber
FROM bookings AS b
JOIN passengers AS p ON b.passenger_id = p.passenger_id
WHERE b.booking_status = 'Confirmed'
ORDER BY p.full_name;

SELECT p.passenger_id AS PassengerID, p.full_name AS PassengerName,
       SUM(pay.final_amount) AS TotalPaid
FROM passengers AS p
JOIN bookings AS b   ON b.passenger_id = p.passenger_id
JOIN payments AS pay ON pay.booking_id = b.booking_id
WHERE pay.payment_status = 'Paid'
GROUP BY p.passenger_id, p.full_name
ORDER BY TotalPaid DESC;

SELECT f.flight_number AS FlightNumber, dep.airport_code AS FromCode, arr.airport_code AS ToCode,
       f.departure_time AS DepartureTime, f.flight_status AS FlightStatus,
       a.seating_capacity - COUNT(b.booking_id) AS SeatsLeft
FROM flights AS f
JOIN airports AS dep ON f.departure_airport_id = dep.airport_id
JOIN airports AS arr ON f.arrival_airport_id   = arr.airport_id
JOIN aircraft AS a   ON f.aircraft_id = a.aircraft_id
LEFT JOIN bookings AS b ON b.flight_id = f.flight_id AND b.booking_status <> 'Cancelled'
WHERE f.flight_status IN ('Scheduled','On Time','Delayed')
GROUP BY f.flight_id, f.flight_number, dep.airport_code, arr.airport_code,
         f.departure_time, f.flight_status, a.seating_capacity
HAVING SeatsLeft > 0
ORDER BY f.departure_time;

SELECT f.flight_number AS FlightNumber, p.full_name AS PassengerName, p.passport_number AS Passport,
       b.seat_number AS Seat, b.travel_class AS Class, b.booking_status AS Status
FROM bookings AS b
JOIN passengers AS p ON b.passenger_id = p.passenger_id
JOIN flights    AS f ON b.flight_id    = f.flight_id
WHERE f.flight_number = 'BG101' AND b.booking_status <> 'Cancelled'
ORDER BY b.seat_number;

SELECT f.flight_number AS FlightNumber, dep.airport_code AS FromCode, arr.airport_code AS ToCode,
       f.departure_time AS DepartureTime, f.flight_status AS FlightStatus
FROM flights AS f
JOIN airports AS dep ON f.departure_airport_id = dep.airport_id
JOIN airports AS arr ON f.arrival_airport_id   = arr.airport_id
WHERE f.flight_status = 'Delayed';

SELECT f.flight_number AS FlightNumber, a.seating_capacity AS Capacity,
       COUNT(b.booking_id) AS BookedSeats,
       ROUND(COUNT(b.booking_id) / a.seating_capacity * 100, 2) AS OccupancyPercent
FROM flights AS f
JOIN aircraft AS a ON f.aircraft_id = a.aircraft_id
LEFT JOIN bookings AS b ON b.flight_id = f.flight_id AND b.booking_status <> 'Cancelled'
GROUP BY f.flight_id, f.flight_number, a.seating_capacity
ORDER BY OccupancyPercent DESC;

SELECT CONCAT(dep.airport_code, ' -> ', arr.airport_code) AS Route,
       COUNT(pay.payment_id) AS PaidTickets,
       SUM(pay.final_amount) AS Revenue
FROM payments AS pay
JOIN bookings AS b   ON pay.booking_id = b.booking_id
JOIN flights  AS f   ON b.flight_id = f.flight_id
JOIN airports AS dep ON f.departure_airport_id = dep.airport_id
JOIN airports AS arr ON f.arrival_airport_id   = arr.airport_id
WHERE pay.payment_status = 'Paid'
GROUP BY dep.airport_code, arr.airport_code
ORDER BY Revenue DESC;

INSERT INTO bookings (booking_date, seat_number, travel_class, booking_status, passenger_id, flight_id)
VALUES (NOW(), '12A', 'Economy', 'Confirmed', 2, 1);

INSERT INTO bookings (booking_date, seat_number, travel_class, booking_status, passenger_id, flight_id)
VALUES (NOW(), '12C', 'Economy', 'Confirmed', 4, 1);

SELECT payment_id, amount, tax_amount, discount_amount, final_amount FROM payments WHERE payment_id = 1;
UPDATE payments SET discount_amount = 300.00 WHERE payment_id = 1;
SELECT payment_id, amount, tax_amount, discount_amount, final_amount FROM payments WHERE payment_id = 1;

DELETE FROM bookings WHERE seat_number = '12C' AND flight_id = 1;
SELECT * FROM booking_log;

CREATE USER IF NOT EXISTS 'airline_admin'@'localhost'  IDENTIFIED BY 'Admin@123';
CREATE USER IF NOT EXISTS 'airline_agent'@'localhost'  IDENTIFIED BY 'Agent@123';
CREATE USER IF NOT EXISTS 'airline_viewer'@'localhost' IDENTIFIED BY 'Viewer@123';

GRANT ALL PRIVILEGES ON airline_reservation.* TO 'airline_admin'@'localhost';

GRANT SELECT ON airline_reservation.* TO 'airline_agent'@'localhost';
GRANT INSERT, UPDATE ON airline_reservation.bookings   TO 'airline_agent'@'localhost';
GRANT INSERT, UPDATE ON airline_reservation.payments   TO 'airline_agent'@'localhost';
GRANT INSERT, UPDATE ON airline_reservation.passengers TO 'airline_agent'@'localhost';

GRANT SELECT ON airline_reservation.flights  TO 'airline_viewer'@'localhost';
GRANT SELECT ON airline_reservation.airports TO 'airline_viewer'@'localhost';

REVOKE UPDATE ON airline_reservation.passengers FROM 'airline_agent'@'localhost';

FLUSH PRIVILEGES;
SHOW GRANTS FOR 'airline_agent'@'localhost';
