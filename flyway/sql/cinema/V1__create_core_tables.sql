-- ============================================================================
-- Domain: Cinema Booking Platform
-- Design: 3NF Relational Schema (Minimum 6 Tables)
-- Explanation: 
--   - Every non-key attribute depends entirely on the primary key (No transitives).
--   - Foreign keys are explicitly named and indexed.
-- ============================================================================

CREATE TABLE movies (
    movie_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL,
    rating VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW() NOT NULL
);

CREATE TABLE halls (
    hall_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    seating_capacity INT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW() NOT NULL
);

CREATE TABLE showtimes (
    showtime_id SERIAL PRIMARY KEY,
    movie_id INT NOT NULL CONSTRAINT fk_showtimes_movie REFERENCES movies(movie_id),
    hall_id INT NOT NULL CONSTRAINT fk_showtimes_hall REFERENCES halls(hall_id),
    start_time TIMESTAMP WITH TIME ZONE NOT NULL,
    ticket_price NUMERIC(10,2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW() NOT NULL
);

CREATE TABLE seats (
    seat_id SERIAL PRIMARY KEY,
    hall_id INT NOT NULL CONSTRAINT fk_seats_hall REFERENCES halls(hall_id) ON DELETE CASCADE,
    row_num VARCHAR(5) NOT NULL,
    seat_num INT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW() NOT NULL,
    CONSTRAINT uq_hall_row_seat UNIQUE (hall_id, row_num, seat_num)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(30),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW() NOT NULL
);

CREATE TABLE bookings (
    booking_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL CONSTRAINT fk_bookings_customer REFERENCES customers(customer_id),
    showtime_id INT NOT NULL CONSTRAINT fk_bookings_showtime REFERENCES showtimes(showtime_id),
    seat_id INT NOT NULL CONSTRAINT fk_bookings_seat REFERENCES seats(seat_id),
    status VARCHAR(20) DEFAULT 'confirmed' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW() NOT NULL,
    CONSTRAINT uq_showtime_seat UNIQUE (showtime_id, seat_id)
);

-- Named indexes for Foreign Keys
CREATE INDEX idx_showtimes_movie ON showtimes(movie_id);
CREATE INDEX idx_showtimes_hall ON showtimes(hall_id);
CREATE INDEX idx_seats_hall ON seats(hall_id);
CREATE INDEX idx_bookings_customer ON bookings(customer_id);
CREATE INDEX idx_bookings_showtime ON bookings(showtime_id);
CREATE INDEX idx_bookings_seat ON bookings(seat_id);