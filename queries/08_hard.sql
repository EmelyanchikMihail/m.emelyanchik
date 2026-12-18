-- 8. Каков рейтинг исполнителей по сумме прослушиваний?
-- Учитывать исполнителей с двумя и более треками, при равенстве дать одно место.
WITH totals AS (
    SELECT r.artist_id, r.name, SUM(t.play_count) AS plays
    FROM artist AS r
    JOIN album AS a ON a.artist_id = r.artist_id
    JOIN track AS t ON t.album_id = a.album_id
    GROUP BY r.artist_id, r.name
    HAVING COUNT(t.track_id) >= 2
)
SELECT DENSE_RANK() OVER (ORDER BY plays DESC) AS place,
       name, plays
FROM totals
ORDER BY place, artist_id;
