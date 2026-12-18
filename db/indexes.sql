BEGIN;

DROP INDEX ix_playlist_user;
DROP INDEX ix_playlist_track_track;
DROP INDEX ix_track_duration;
DROP INDEX ix_track_plays;
DROP INDEX ix_album_year;

ANALYZE artist;
ANALYZE album;
ANALYZE app_user;
ANALYZE track;
ANALYZE playlist;
ANALYZE playlist_track;

-- Запросы 1–10 без дополнительных индексов.
EXPLAIN (ANALYZE, BUFFERS)
SELECT track_id, title, duration_seconds
FROM track
WHERE duration_seconds >= 180 AND duration_seconds <= 210
ORDER BY duration_seconds, track_id;

EXPLAIN (ANALYZE, BUFFERS)
SELECT track_id, title, play_count
FROM track
WHERE play_count > 0
ORDER BY play_count DESC, track_id
LIMIT 3;

EXPLAIN (ANALYZE, BUFFERS)
SELECT DISTINCT country
FROM artist
WHERE country <> 'Россия'
ORDER BY country;

EXPLAIN (ANALYZE, BUFFERS)
SELECT COUNT(*) AS public_count,
       COUNT(*) - COUNT(description) AS without_description
FROM playlist
WHERE is_public;

EXPLAIN (ANALYZE, BUFFERS)
SELECT a.release_year, a.title, r.name AS artist
FROM album AS a
JOIN artist AS r ON r.artist_id = a.artist_id
WHERE a.release_year >= 2010 AND a.release_year <= 2013
ORDER BY a.release_year, a.album_id;

EXPLAIN (ANALYZE, BUFFERS)
SELECT u.username, COUNT(p.playlist_id) AS playlist_count
FROM app_user AS u
LEFT JOIN playlist AS p ON p.app_user_id = u.app_user_id
GROUP BY u.app_user_id, u.username
ORDER BY playlist_count DESC, u.app_user_id;

EXPLAIN (ANALYZE, BUFFERS)
SELECT t.title, r.name AS artist, t.duration_seconds
FROM playlist_track AS pt
JOIN track AS t ON t.track_id = pt.track_id
JOIN album AS a ON a.album_id = t.album_id
JOIN artist AS r ON r.artist_id = a.artist_id
WHERE pt.playlist_id = 1
ORDER BY pt.added_at, t.track_id;

EXPLAIN (ANALYZE, BUFFERS)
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

EXPLAIN (ANALYZE, BUFFERS)
WITH public_tracks AS (
    SELECT pt.track_id
    FROM playlist AS p
    JOIN playlist_track AS pt ON pt.playlist_id = p.playlist_id
    WHERE p.is_public
)
SELECT t.title, r.name AS artist, t.play_count
FROM track AS t
JOIN album AS a ON a.album_id = t.album_id
JOIN artist AS r ON r.artist_id = a.artist_id
LEFT JOIN public_tracks AS x ON x.track_id = t.track_id
WHERE t.play_count >= 10000 AND x.track_id IS NULL
ORDER BY t.play_count DESC, t.track_id;

EXPLAIN (ANALYZE, BUFFERS)
SELECT u.username, COUNT(DISTINCT p.playlist_id) AS playlists,
       COUNT(pt.track_id) AS first_day_additions
FROM app_user AS u
JOIN playlist AS p ON p.app_user_id = u.app_user_id
LEFT JOIN playlist_track AS pt ON pt.playlist_id = p.playlist_id
    AND pt.added_at >= p.created_at
    AND pt.added_at < p.created_at + INTERVAL '24 hours'
WHERE p.is_public
GROUP BY u.app_user_id, u.username
HAVING COUNT(DISTINCT p.playlist_id) >= 2
ORDER BY first_day_additions DESC, u.app_user_id;

CREATE INDEX ix_playlist_user ON playlist (app_user_id);
CREATE INDEX ix_playlist_track_track ON playlist_track (track_id);
CREATE INDEX ix_track_duration ON track (duration_seconds, track_id);
CREATE INDEX ix_track_plays ON track (play_count DESC, track_id);
CREATE INDEX ix_album_year ON album (release_year, album_id);

-- Те же запросы после создания индексов.
EXPLAIN (ANALYZE, BUFFERS)
SELECT track_id, title, duration_seconds
FROM track
WHERE duration_seconds >= 180 AND duration_seconds <= 210
ORDER BY duration_seconds, track_id;

EXPLAIN (ANALYZE, BUFFERS)
SELECT track_id, title, play_count
FROM track
WHERE play_count > 0
ORDER BY play_count DESC, track_id
LIMIT 3;

EXPLAIN (ANALYZE, BUFFERS)
SELECT DISTINCT country
FROM artist
WHERE country <> 'Россия'
ORDER BY country;

EXPLAIN (ANALYZE, BUFFERS)
SELECT COUNT(*) AS public_count,
       COUNT(*) - COUNT(description) AS without_description
FROM playlist
WHERE is_public;

EXPLAIN (ANALYZE, BUFFERS)
SELECT a.release_year, a.title, r.name AS artist
FROM album AS a
JOIN artist AS r ON r.artist_id = a.artist_id
WHERE a.release_year >= 2010 AND a.release_year <= 2013
ORDER BY a.release_year, a.album_id;

EXPLAIN (ANALYZE, BUFFERS)
SELECT u.username, COUNT(p.playlist_id) AS playlist_count
FROM app_user AS u
LEFT JOIN playlist AS p ON p.app_user_id = u.app_user_id
GROUP BY u.app_user_id, u.username
ORDER BY playlist_count DESC, u.app_user_id;

EXPLAIN (ANALYZE, BUFFERS)
SELECT t.title, r.name AS artist, t.duration_seconds
FROM playlist_track AS pt
JOIN track AS t ON t.track_id = pt.track_id
JOIN album AS a ON a.album_id = t.album_id
JOIN artist AS r ON r.artist_id = a.artist_id
WHERE pt.playlist_id = 1
ORDER BY pt.added_at, t.track_id;

EXPLAIN (ANALYZE, BUFFERS)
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

EXPLAIN (ANALYZE, BUFFERS)
WITH public_tracks AS (
    SELECT pt.track_id
    FROM playlist AS p
    JOIN playlist_track AS pt ON pt.playlist_id = p.playlist_id
    WHERE p.is_public
)
SELECT t.title, r.name AS artist, t.play_count
FROM track AS t
JOIN album AS a ON a.album_id = t.album_id
JOIN artist AS r ON r.artist_id = a.artist_id
LEFT JOIN public_tracks AS x ON x.track_id = t.track_id
WHERE t.play_count >= 10000 AND x.track_id IS NULL
ORDER BY t.play_count DESC, t.track_id;

EXPLAIN (ANALYZE, BUFFERS)
SELECT u.username, COUNT(DISTINCT p.playlist_id) AS playlists,
       COUNT(pt.track_id) AS first_day_additions
FROM app_user AS u
JOIN playlist AS p ON p.app_user_id = u.app_user_id
LEFT JOIN playlist_track AS pt ON pt.playlist_id = p.playlist_id
    AND pt.added_at >= p.created_at
    AND pt.added_at < p.created_at + INTERVAL '24 hours'
WHERE p.is_public
GROUP BY u.app_user_id, u.username
HAVING COUNT(DISTINCT p.playlist_id) >= 2
ORDER BY first_day_additions DESC, u.app_user_id;

ROLLBACK;
