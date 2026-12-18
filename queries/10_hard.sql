-- 10. Сколько треков добавили в открытые плейлисты каждого автора
-- за первые 24 часа после создания каждого списка? Включить авторов
-- с двумя и более открытыми плейлистами, даже если добавлений не было.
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
