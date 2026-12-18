-- 6. Сколько плейлистов создал каждый пользователь, включая тех, у кого их нет?
SELECT u.username, COUNT(p.playlist_id) AS playlist_count
FROM app_user AS u
LEFT JOIN playlist AS p ON p.app_user_id = u.app_user_id
GROUP BY u.app_user_id, u.username
ORDER BY playlist_count DESC, u.app_user_id;
