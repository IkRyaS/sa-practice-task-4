SELECT
    AVG(total) AS avg_total,
    MAX(total) AS max_total,
    MIN(total) AS min_total,
    SUM(total) AS sum_total
FROM quota;

SELECT
    h.name AS hotel_name,
    rc.name AS room_category,
    q.stay_date,
    q.total,
    q.sold,
    q.available
FROM hotel h
JOIN room_category rc ON rc.hotel_id = h.hotel_id
JOIN quota q ON q.category_id = rc.category_id
ORDER BY h.name, rc.name, q.stay_date;

SELECT
    h.name AS hotel_name,
    COUNT(DISTINCT rc.category_id) AS categories_count,
    SUM(q.total) AS total_quota,
    SUM(q.sold) AS total_sold,
    ROUND(100.0 * SUM(q.sold) / NULLIF(SUM(q.total), 0), 2) AS sell_through_pct
FROM hotel h
JOIN room_category rc ON rc.hotel_id = h.hotel_id
JOIN quota q ON q.category_id = rc.category_id
GROUP BY h.name
ORDER BY sell_through_pct DESC;

SELECT
    rc.name AS room_category,
    q.stay_date,
    q.total
FROM room_category rc
JOIN quota q ON q.category_id = rc.category_id
WHERE q.total > (
    SELECT AVG(total)
    FROM quota
)
ORDER BY q.total DESC;

SELECT
    h.name AS hotel_name,
    rc.name AS room_category,
    q.stay_date,
    q.total,
    q.sold,
    q.available,
    CASE
        WHEN q.available = 0 THEN 'Нет в продаже'
        WHEN q.available < q.total * 0.3 THEN 'Мало мест'
        ELSE 'Достаточно мест'
    END AS availability_status
FROM hotel h
JOIN room_category rc ON rc.hotel_id = h.hotel_id
JOIN quota q ON q.category_id = rc.category_id
ORDER BY h.name, rc.name, q.stay_date;