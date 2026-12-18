-- 2. Какие три трека с прослушиваниями самые популярные?
-- При равенстве выше трек с меньшим номером.
SELECT track_id, title, play_count
FROM track
WHERE play_count > 0
ORDER BY play_count DESC, track_id
LIMIT 3;
