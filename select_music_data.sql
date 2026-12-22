-- Задание 2. Простые SELECT-запросы.

-- 2.1. Название и продолжительность самого длительного трека.
SELECT title, duration_seconds
FROM tracks
WHERE duration_seconds = (
    SELECT MAX(duration_seconds)
    FROM tracks
);

-- 2.2. Треки продолжительностью не менее 3,5 минут (210 секунд).
SELECT title
FROM tracks
WHERE duration_seconds >= 210;

-- 2.3. Сборники, выпущенные в 2018–2020 годах включительно.
SELECT title
FROM collections
WHERE release_year BETWEEN 2018 AND 2020;

-- 2.4. Исполнители, имена которых состоят из одного слова.
SELECT name
FROM artists
WHERE TRIM(name) <> ''
    AND TRIM(name) !~ '[[:space:]]';

-- 2.5. Треки, содержащие целое слово «мой» или «my».
-- ~* — поиск без учёта регистра, \m и \M — границы слова.
SELECT title
FROM tracks
WHERE title ~* '\m(мой|my)\M';


-- Задание 3. Группировки и объединения таблиц.

-- 3.1. Количество исполнителей в каждом жанре, включая пустые жанры.
SELECT g.name AS genre, COUNT(ag.artist_id) AS artist_count
FROM genres AS g
LEFT JOIN artist_genres AS ag ON g.id = ag.genre_id
GROUP BY g.id, g.name
ORDER BY g.name;

-- 3.2. Количество треков в альбомах 2019–2020 годов.
SELECT COUNT(t.id) AS track_count
FROM tracks AS t
JOIN albums AS a ON t.album_id = a.id
WHERE a.release_year BETWEEN 2019 AND 2020;

-- 3.3. Средняя продолжительность треков по каждому альбому.
SELECT a.title, ROUND(AVG(t.duration_seconds), 2) AS avg_duration_seconds
FROM albums AS a
LEFT JOIN tracks AS t ON a.id = t.album_id
GROUP BY a.id, a.title
ORDER BY a.title;

-- 3.4. Исполнители, которые не выпускали ни одного альбома в 2020 году.
SELECT ar.name
FROM artists AS ar
WHERE NOT EXISTS (
    SELECT 1
    FROM album_artists AS aa
    JOIN albums AS a ON aa.album_id = a.id
    WHERE aa.artist_id = ar.id
        AND a.release_year = 2020
)
ORDER BY ar.name;

-- 3.5. Сборники, в которых присутствует исполнитель Aster.
SELECT DISTINCT c.title
FROM collections AS c
JOIN collection_tracks AS ct ON c.id = ct.collection_id
JOIN tracks AS t ON ct.track_id = t.id
JOIN album_artists AS aa ON t.album_id = aa.album_id
JOIN artists AS ar ON aa.artist_id = ar.id
WHERE ar.name = 'Aster'
ORDER BY c.title;


-- Задание 4. Дополнительные SELECT-запросы.

-- 4.1. Альбомы с исполнителями, относящимися более чем к одному жанру.
SELECT DISTINCT a.title
FROM albums AS a
JOIN album_artists AS aa ON a.id = aa.album_id
WHERE aa.artist_id IN (
    SELECT artist_id
    FROM artist_genres
    GROUP BY artist_id
    HAVING COUNT(DISTINCT genre_id) > 1
)
ORDER BY a.title;

-- 4.2. Треки, которые не вошли ни в один сборник.
SELECT t.title
FROM tracks AS t
LEFT JOIN collection_tracks AS ct ON t.id = ct.track_id
WHERE ct.track_id IS NULL
ORDER BY t.title;

-- 4.3. Все исполнители самых коротких треков (включая совпадения).
SELECT DISTINCT ar.name
FROM artists AS ar
JOIN album_artists AS aa ON ar.id = aa.artist_id
JOIN tracks AS t ON aa.album_id = t.album_id
WHERE t.duration_seconds = (
    SELECT MIN(duration_seconds)
    FROM tracks
)
ORDER BY ar.name;

-- 4.4. Все альбомы с наименьшим количеством треков.
WITH album_track_counts AS (
    SELECT a.id, a.title, COUNT(t.id) AS track_count
    FROM albums AS a
    LEFT JOIN tracks AS t ON a.id = t.album_id
    GROUP BY a.id, a.title
)
SELECT title
FROM album_track_counts
WHERE track_count = (
    SELECT MIN(track_count)
    FROM album_track_counts
)
ORDER BY title;
