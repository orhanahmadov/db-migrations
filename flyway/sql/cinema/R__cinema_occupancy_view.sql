CREATE OR REPLACE VIEW cinema_occupancy_view AS
SELECT 
    m.title AS movie_title,
    h.name AS hall_name,
    s.start_time,
    COUNT(b.booking_id) AS tickets_booked,
    h.seating_capacity - COUNT(b.booking_id) AS remaining_seats
FROM showtimes s
JOIN movies m ON s.movie_id = m.movie_id
JOIN halls h ON s.hall_id = h.hall_id
LEFT JOIN bookings b ON s.showtime_id = b.showtime_id AND b.status = 'confirmed'
GROUP BY m.title, h.name, s.start_time, h.seating_capacity;