-- 3. Из каких стран, кроме России, есть исполнители в каталоге?
SELECT DISTINCT country
FROM artist
WHERE country <> 'Россия'
ORDER BY country;
