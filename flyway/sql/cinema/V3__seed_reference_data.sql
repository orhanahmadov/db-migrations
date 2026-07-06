databaseChangeLog:
  - changeSet:
      id: 9-seed-movies
      author: orkhan
      changes:
        - sql:
            sql: |
              INSERT INTO movies (title, duration_minutes, rating) VALUES
              ('Inception', 148, 'PG-13'),
              ('The Dark Knight', 152, 'R'),
              ('Interstellar', 169, 'PG-13');
      rollback:
        - sql:
            sql: DELETE FROM movies;

  - changeSet:
      id: 10-seed-halls
      author: orkhan
      changes:
        - sql:
            sql: |
              INSERT INTO halls (name, seating_capacity) VALUES
              ('IMAX Hall', 300),
              ('Dolby Atmos Suite', 150),
              ('Standard Hall 3', 200);
      rollback:
        - sql:
            sql: DELETE FROM halls;

  - changeSet:
      id: 11-seed-showtimes
      author: orkhan
      changes:
        - sql:
            sql: |
              INSERT INTO showtimes (movie_id, hall_id, start_time, ticket_price) VALUES
              (1, 1, '2026-08-01 18:00:00+04', 15.00),
              (2, 2, '2026-08-01 21:00:00+04', 18.50),
              (3, 3, '2026-08-02 15:00:00+04', 10.00);
      rollback:
        - sql:
            sql: DELETE FROM showtimes;

  - changeSet:
      id: 12-seed-seats
      author: orkhan
      changes:
        - sql:
            sql: |
              INSERT INTO seats (hall_id, row_num, seat_num) VALUES
              (1, 'A', 1),
              (1, 'A', 2),
              (2, 'B', 10);
      rollback:
        - sql:
            sql: DELETE FROM seats;

  - changeSet:
      id: 13-seed-customers
      author: orkhan
      changes:
        - sql:
            sql: |
              INSERT INTO customers (full_name, email, phone, loyalty_tier) VALUES
              ('Orkhan Ahmadov', 'orkhan@example.com', '+994501234567', 'gold'),
              ('John Doe', 'john.doe@example.com', '+12025550143', 'silver'),
              ('Jane Smith', 'jane.smith@example.com', '+442079460192', 'bronze');
      rollback:
        - sql:
            sql: DELETE FROM customers;

  - changeSet:
      id: 14-seed-bookings
      author: orkhan
      changes:
        - sql:
            sql: |
              INSERT INTO bookings (customer_id, showtime_id, seat_id, status) VALUES
              (1, 1, 1, 'confirmed'),
              (2, 2, 3, 'confirmed');
      rollback:
        - sql:
            sql: DELETE FROM bookings;