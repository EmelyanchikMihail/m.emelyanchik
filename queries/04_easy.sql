-- 4. Сколько открытых плейлистов есть на сервисе и у скольких нет описания?
SELECT COUNT(*) AS public_count,
       COUNT(*) - COUNT(description) AS without_description
FROM playlist
WHERE is_public;
