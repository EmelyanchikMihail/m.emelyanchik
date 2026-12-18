-- 5. Какие альбомы вышли с 2010 по 2013 год включительно и кто их выпустил?
SELECT a.release_year, a.title, r.name AS artist
FROM album AS a
JOIN artist AS r ON r.artist_id = a.artist_id
WHERE a.release_year >= 2010 AND a.release_year <= 2013
ORDER BY a.release_year, a.album_id;
