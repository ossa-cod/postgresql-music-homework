-- Задание 1. Заполнение музыкальной базы данных.
-- Выполнять один раз после CREATE в новой пустой базе.
-- Все музыкальные данные вымышлены. Продолжительность — в секундах.

BEGIN;

INSERT INTO genres (id, name)
VALUES
    (1, 'Rock'),
    (2, 'Pop'),
    (3, 'Electronic');

INSERT INTO artists (id, name)
VALUES
    (1, 'Aster'),
    (2, 'Luna'),
    (3, 'Northern Lights'),
    (4, 'Nova'),
    (5, 'Тихий океан');

INSERT INTO albums (id, title, release_year)
VALUES
    (1, 'First Light', 2019),
    (2, 'City Echoes', 2020),
    (3, 'Ocean Dreams', 2021),
    (4, 'New Horizon', 2018),
    (5, 'Evening Sky', 2022);

INSERT INTO tracks (id, title, duration_seconds, album_id)
VALUES
    (1, 'My Way Home', 245, 1),
    (2, 'Morning Light', 180, 1),
    (3, 'Мой мир', 210, 1),
    (4, 'City Lights', 320, 2),
    (5, 'My Heart', 235, 2),
    (6, 'Myself Again', 190, 2),
    (7, 'Мойка', 200, 3),
    (8, 'Blue Ocean', 120, 4),
    (9, 'Silver Sky', 120, 5);

INSERT INTO collections (id, title, release_year)
VALUES
    (1, 'Best of Rock', 2019),
    (2, 'Night Mix', 2020),
    (3, 'Golden Hits', 2018),
    (4, 'Summer Playlist', 2022);

INSERT INTO artist_genres (artist_id, genre_id)
VALUES
    (1, 1),
    (1, 2),
    (2, 2),
    (3, 3),
    (4, 1),
    (5, 3);

INSERT INTO album_artists (album_id, artist_id)
VALUES
    (1, 1),
    (2, 2),
    (2, 3),
    (3, 2),
    (4, 4),
    (5, 5);

INSERT INTO collection_tracks (collection_id, track_id)
VALUES
    (1, 1),
    (1, 3),
    (2, 4),
    (2, 5),
    (3, 8),
    (4, 1),
    (4, 7);

-- ID заданы явно: синхронизируем SERIAL для следующих добавлений.
ALTER SEQUENCE genres_id_seq RESTART WITH 4;
ALTER SEQUENCE artists_id_seq RESTART WITH 6;
ALTER SEQUENCE albums_id_seq RESTART WITH 6;
ALTER SEQUENCE tracks_id_seq RESTART WITH 10;
ALTER SEQUENCE collections_id_seq RESTART WITH 5;

COMMIT;
