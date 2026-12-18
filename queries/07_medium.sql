-- 7. Что входит в плейлист № 1? Показать треки и исполнителей
-- в порядке добавления, при совпадении времени сортировать по номеру трека.
SELECT t.title, r.name AS artist, t.duration_seconds
FROM playlist_track AS pt
JOIN track AS t ON t.track_id = pt.track_id
JOIN album AS a ON a.album_id = t.album_id
JOIN artist AS r ON r.artist_id = a.artist_id
WHERE pt.playlist_id = 1
ORDER BY pt.added_at, t.track_id;
