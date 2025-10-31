-- 1. Название и продолжительность самого длительного трека
SELECT 'Задание 2.1: Самый длинный трек' as task;
SELECT Title, 
       Duration || ' сек' as Duration,
       (Duration / 60) || ':' || LPAD((Duration % 60)::text, 2, '0') as Duration_Formatted
FROM Track 
ORDER BY Duration DESC 
LIMIT 1;

-- 2. Название треков, продолжительность которых не менее 3,5 минут (210 секунд)
SELECT 'Задание 2.2: Треки не менее 3.5 минут' as task;
SELECT Title, 
       Duration || ' сек' as Duration,
       (Duration / 60) || ':' || LPAD((Duration % 60)::text, 2, '0') as Duration_Formatted
FROM Track 
WHERE Duration >= 210 
ORDER BY Duration DESC;

-- 3. Названия сборников, вышедших в период с 2018 по 2020 год включительно
SELECT 'Задание 2.3: Сборники 2018-2020' as task;
SELECT Title, ReleaseYear 
FROM Collection 
WHERE ReleaseYear BETWEEN 2018 AND 2020 
ORDER BY ReleaseYear;

-- 4. Исполнители, чьё имя состоит из одного слова
SELECT 'Задание 2.4: Исполнители с одним словом в имени' as task;
SELECT Name 
FROM Artist 
WHERE Name NOT LIKE '% %' AND Name NOT LIKE '%-%';

-- 5. Название треков, которые содержат слово «мой» или «my» (ИСПРАВЛЕННЫЙ ЗАПРОС)
SELECT 'Задание 2.5: Треки содержащие "мой" или "my"' as task;
SELECT Title, AlbumID 
FROM Track 
WHERE string_to_array(lower(Title), ' ') && ARRAY['мой', 'my'];

-- ЗАДАНИЕ 3

-- 1. Количество исполнителей в каждом жанре
SELECT 'Задание 3.1: Количество исполнителей по жанрам' as task;
SELECT g.Name AS Genre, 
       COUNT(ag.ArtistID) AS ArtistCount
FROM Genre g
LEFT JOIN ArtistGenre ag ON g.GenreID = ag.GenreID
GROUP BY g.GenreID, g.Name
ORDER BY ArtistCount DESC;

-- 2. Количество треков, вошедших в альбомы 2019–2020 годов
SELECT 'Задание 3.2: Треки в альбомах 2019-2020' as task;
SELECT COUNT(t.TrackID) AS TrackCount,
       STRING_AGG(a.Title, ', ') AS Albums
FROM Track t
JOIN Album a ON t.AlbumID = a.AlbumID
WHERE a.ReleaseYear BETWEEN 2019 AND 2020;

-- 3. Средняя продолжительность треков по каждому альбому
SELECT 'Задание 3.3: Средняя продолжительность треков по альбомам' as task;
SELECT a.Title AS Album, 
       ar.Name AS Artist,
       ROUND(AVG(t.Duration), 2) AS AvgDuration,
       COUNT(t.TrackID) AS TrackCount,
       ROUND(AVG(t.Duration)/60, 2) || ' мин' AS AvgDuration_Minutes
FROM Album a
JOIN Track t ON a.AlbumID = t.AlbumID
JOIN AlbumArtist aa ON a.AlbumID = aa.AlbumID
JOIN Artist ar ON aa.ArtistID = ar.ArtistID
WHERE aa.IsMainArtist = TRUE
GROUP BY a.AlbumID, a.Title, ar.ArtistID, ar.Name
ORDER BY AvgDuration DESC;

-- 4. Все исполнители, которые не выпустили альбомы в 2020 году
SELECT 'Задание 3.4: Исполнители без альбомов в 2020 году' as task;
SELECT DISTINCT ar.Name AS Artist
FROM Artist ar
WHERE ar.ArtistID NOT IN (
    SELECT DISTINCT aa.ArtistID
    FROM AlbumArtist aa
    JOIN Album al ON aa.AlbumID = al.AlbumID
    WHERE al.ReleaseYear = 2020
)
ORDER BY ar.Name;

-- 5. Названия сборников, в которых присутствует конкретный исполнитель (Taylor Swift)
SELECT 'Задание 3.5: Сборники с Taylor Swift' as task;
SELECT DISTINCT c.Title AS Collection, 
       c.ReleaseYear,
       ar.Name AS Artist
FROM Collection c
JOIN TrackCollection tc ON c.CollectionID = tc.CollectionID
JOIN Track t ON tc.TrackID = t.TrackID
JOIN Album al ON t.AlbumID = al.AlbumID
JOIN AlbumArtist aa ON al.AlbumID = aa.AlbumID
JOIN Artist ar ON aa.ArtistID = ar.ArtistID
WHERE ar.Name = 'Taylor Swift'
ORDER BY c.ReleaseYear DESC;

-- ЗАДАНИЕ 4 (необязательное)

-- 1. Названия альбомов, в которых присутствуют исполнители более чем одного жанра
SELECT 'Задание 4.1: Альбомы с исполнителями нескольких жанров' as task;
SELECT a.Title AS Album, 
       ar.Name AS Artist, 
       COUNT(DISTINCT ag.GenreID) AS GenreCount,
       STRING_AGG(g.Name, ', ') AS Genres
FROM Album a
JOIN AlbumArtist aa ON a.AlbumID = aa.AlbumID
JOIN Artist ar ON aa.ArtistID = ar.ArtistID
JOIN ArtistGenre ag ON ar.ArtistID = ag.ArtistID
JOIN Genre g ON ag.GenreID = g.GenreID
GROUP BY a.AlbumID, a.Title, ar.ArtistID, ar.Name
HAVING COUNT(DISTINCT ag.GenreID) > 1
ORDER BY GenreCount DESC, a.Title;

-- 2. Наименования треков, которые не входят в сборники
SELECT 'Задание 4.2: Треки не входящие в сборники' as task;
SELECT t.Title AS Track, 
       a.Title AS Album,
       ar.Name AS Artist
FROM Track t
LEFT JOIN TrackCollection tc ON t.TrackID = tc.TrackID
JOIN Album a ON t.AlbumID = a.AlbumID
JOIN AlbumArtist aa ON a.AlbumID = aa.AlbumID
JOIN Artist ar ON aa.ArtistID = ar.ArtistID
WHERE tc.TrackID IS NULL AND aa.IsMainArtist = TRUE
ORDER BY a.Title, t.Title;

-- 3. Исполнитель или исполнители, написавшие самый короткий по продолжительности трек (ИСПРАВЛЕННЫЙ ЗАПРОС)
SELECT 'Задание 4.3: Исполнители самого короткого трека' as task;
SELECT ar.Name AS Artist, 
       t.Title AS Track, 
       t.Duration || ' сек' AS Duration,
       al.Title AS Album
FROM Track t
JOIN Album al ON t.AlbumID = al.AlbumID
JOIN AlbumArtist aa ON al.AlbumID = aa.AlbumID
JOIN Artist ar ON aa.ArtistID = ar.ArtistID
WHERE t.Duration = (SELECT MIN(Duration) FROM Track)
ORDER BY ar.Name;

-- 4. Названия альбомов, содержащих наименьшее количество треков
SELECT 'Задание 4.4: Альбомы с наименьшим количеством треков' as task;
WITH AlbumTrackCounts AS (
    SELECT a.AlbumID, 
           a.Title AS Album, 
           ar.Name AS Artist,
           COUNT(t.TrackID) AS TrackCount
    FROM Album a
    JOIN Track t ON a.AlbumID = t.AlbumID
    JOIN AlbumArtist aa ON a.AlbumID = aa.AlbumID
    JOIN Artist ar ON aa.ArtistID = ar.ArtistID
    WHERE aa.IsMainArtist = TRUE
    GROUP BY a.AlbumID, a.Title, ar.ArtistID, ar.Name
),
MinTrackCount AS (
    SELECT MIN(TrackCount) AS MinCount
    FROM AlbumTrackCounts
)
SELECT atc.Album, 
       atc.Artist, 
       atc.TrackCount
FROM AlbumTrackCounts atc
CROSS JOIN MinTrackCount mtc
WHERE atc.TrackCount = mtc.MinCount
ORDER BY atc.Album;

-- Финальная проверка выполнения требований задания
DO $$ 
BEGIN
    RAISE NOTICE '=========================================';
    RAISE NOTICE 'ПРОВЕРКА ВЫПОЛНЕНИЯ ТРЕБОВАНИЙ ЗАДАНИЯ';
    RAISE NOTICE '=========================================';
    
    RAISE NOTICE '✅ Не менее 4 исполнителей: %', (SELECT COUNT(*) FROM Artist) >= 4;
    RAISE NOTICE '✅ Не менее 3 жанров: %', (SELECT COUNT(*) FROM Genre) >= 3;
    RAISE NOTICE '✅ Не менее 3 альбомов: %', (SELECT COUNT(*) FROM Album) >= 3;
    RAISE NOTICE '✅ Не менее 6 треков: %', (SELECT COUNT(*) FROM Track) >= 6;
    RAISE NOTICE '✅ Не менее 4 сборников: %', (SELECT COUNT(*) FROM Collection) >= 4;
    RAISE NOTICE '✅ Все таблицы связей заполнены: %', 
        (SELECT COUNT(*) FROM ArtistGenre) > 0 AND 
        (SELECT COUNT(*) FROM AlbumArtist) > 0 AND 
        (SELECT COUNT(*) FROM TrackCollection) > 0;
END $$;