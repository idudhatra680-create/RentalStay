UPDATE Bookings
SET MoveInDate = DATEADD(year, 2, MoveInDate)
WHERE YEAR(MoveInDate) = 2024;