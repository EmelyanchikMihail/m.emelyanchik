-- 1. Какие треки для короткой поездки длятся от 180 до 210 секунд включительно?
SELECT track_id, title, duration_seconds
FROM track
WHERE duration_seconds >= 180 AND duration_seconds <= 210
ORDER BY duration_seconds, track_id;
