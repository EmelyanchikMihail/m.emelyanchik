-- 9. Какие треки с 10 000 прослушиваний и более ещё не попали
-- ни в один открытый плейлист? Вывести трек, исполнителя и число прослушиваний.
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
