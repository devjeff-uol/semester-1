-- W1
SELECT
    m.membership, COUNT(t.trip_id) as number_of_trips, ROUND(SUM(t.cost), 2) as total_cost
    FROM members m
    JOIN trips t ON m.member_id = t.member_id
    GROUP BY membership
    ORDER BY number_of_trips DESC;

-- W2
SELECT
    m.first_name, m.last_name, COUNT(t.trip_id) as number_of_trips
    FROM members m
    JOIN trips t ON m.member_id = t.member_id
    GROUP BY m.first_name, m.last_name
    HAVING number_of_trips > 10
    ORDER BY number_of_trips DESC, m.last_name;

-- W3
SELECT
    t.trip_id, m.last_name, s.name, t.duration_mins
    FROM trips t
    JOIN members m ON t.member_id = m.member_id
    JOIN stations s ON t.start_station = s.station_id
    WHERE t.duration_mins > 60
    ORDER BY t.duration_mins DESC;

-- W4
SELECT
    s.name, COUNT(t.trip_id) as number_of_trips
    FROM stations s
    JOIN trips t ON t.start_station = s.station_id
    WHERE t.start_time LIKE '2026-11%'
    GROUP BY s.name
    HAVING number_of_trips > 5
    ORDER BY number_of_trips DESC, s.name;

-- W5
SELECT
    m.last_name, ROUND(SUM(t.cost), 2) as total_spent
    FROM members m
    JOIN trips t ON m.member_id = t.member_id
    JOIN bikes b ON t.bike_id = b.bike_id
    WHERE b.bike_type = 'electric'
    GROUP BY m.last_name
    HAVING total_spent > 50
    ORDER BY total_spent DESC;