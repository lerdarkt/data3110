INSERT INTO Genre (Name, Description) VALUES 
    ('Rock', 'Рок-музыка различных направлений'),
    ('Pop', 'Популярная музыка'),
    ('Jazz', 'Джазовая музыка'),
    ('Classical', 'Классическая музыка'),
    ('Electronic', 'Электронная музыка'),
    ('Hip Hop', 'Хип-хоп и рэп'),
    ('R&B', 'Ритм-энд-блюз'),
    ('Indie', 'Инди-музыка')
ON CONFLICT (Name) DO NOTHING;

-- Вставка тестовых исполнителей
INSERT INTO Artist (Name, Bio) VALUES 
    ('The Beatles', 'Британская рок-группа из Ливерпуля'),
    ('Queen', 'Британская рок-группа'),
    ('Miles Davis', 'Американский джазовый трубач'),
    ('Daft Punk', 'Французский электронный дуэт'),
    ('Taylor Swift', 'Американская певица и автор песен'),
    ('Adele', 'Британская певица и автор песен'),
    ('Arctic Monkeys', 'Британская инди-рок группа'),
    ('Billie Eilish', 'Американская певица и автор песен')
ON CONFLICT DO NOTHING;

-- Вставка тестовых альбомов
INSERT INTO Album (Title, ReleaseYear, CoverURL) VALUES 
    ('Abbey Road', 1969, 'https://example.com/abbeyroad.jpg'),
    ('A Night at the Opera', 1975, 'https://example.com/nightatopera.jpg'),
    ('Kind of Blue', 1959, 'https://example.com/kindofblue.jpg'),
    ('Random Access Memories', 2013, 'https://example.com/ram.jpg'),
    ('1989', 2014, 'https://example.com/1989.jpg'),
    ('AM', 2013, 'https://example.com/am.jpg'),
    ('25', 2015, 'https://example.com/25.jpg'),
    ('When We All Fall Asleep', 2019, 'https://example.com/wwafa.jpg'),
    ('Future Nostalgia', 2020, 'https://example.com/futurenostalgia.jpg')
ON CONFLICT DO NOTHING;

-- Вставка связей исполнителей с жанрами
INSERT INTO ArtistGenre (ArtistID, GenreID) VALUES 
    (1, 1), -- The Beatles - Rock
    (1, 2), -- The Beatles - Pop
    (2, 1), -- Queen - Rock
    (3, 3), -- Miles Davis - Jazz
    (4, 5), -- Daft Punk - Electronic
    (5, 2), -- Taylor Swift - Pop
    (6, 2), -- Adele - Pop
    (6, 7), -- Adele - R&B
    (7, 1), -- Arctic Monkeys - Rock
    (7, 8), -- Arctic Monkeys - Indie
    (8, 2), -- Billie Eilish - Pop
    (8, 5)  -- Billie Eilish - Electronic
ON CONFLICT DO NOTHING;

-- Вставка связей альбомов с исполнителями
INSERT INTO AlbumArtist (AlbumID, ArtistID, IsMainArtist) VALUES 
    (1, 1, TRUE),  -- Abbey Road - The Beatles
    (2, 2, TRUE),  -- A Night at the Opera - Queen
    (3, 3, TRUE),  -- Kind of Blue - Miles Davis
    (4, 4, TRUE),  -- Random Access Memories - Daft Punk
    (5, 5, TRUE),  -- 1989 - Taylor Swift
    (6, 7, TRUE),  -- AM - Arctic Monkeys
    (7, 6, TRUE),  -- 25 - Adele
    (8, 8, TRUE),  -- When We All Fall Asleep - Billie Eilish
    (9, 5, TRUE)   -- Future Nostalgia - Taylor Swift
ON CONFLICT DO NOTHING;

-- Вставка тестовых треков (включая тестовые данные для проверки поиска слов)
INSERT INTO Track (Title, Duration, TrackNumber, AlbumID, AudioFileURL) VALUES 
    ('Come Together', 259, 1, 1, 'https://example.com/come_together.mp3'),
    ('Something', 182, 2, 1, 'https://example.com/something.mp3'),
    ('Bohemian Rhapsody', 354, 1, 2, 'https://example.com/bohemian.mp3'),
    ('So What', 562, 1, 3, 'https://example.com/sowhat.mp3'),
    ('Get Lucky', 369, 1, 4, 'https://example.com/getlucky.mp3'),
    ('Shake It Off', 219, 1, 5, 'https://example.com/shakeitoff.mp3'),
    ('Do I Wanna Know?', 272, 1, 6, 'https://example.com/diwk.mp3'),
    ('R U Mine?', 201, 2, 6, 'https://example.com/rumine.mp3'),
    ('Hello', 295, 1, 7, 'https://example.com/hello.mp3'),
    ('When We Were Young', 291, 2, 7, 'https://example.com/wwyw.mp3'),
    ('bad guy', 194, 1, 8, 'https://example.com/badguy.mp3'),
    ('my strange addiction', 179, 2, 8, 'https://example.com/mystrange.mp3'),
    ('Love Story', 235, 3, 5, 'https://example.com/lovestory.mp3'),
    ('All Too Well', 329, 4, 5, 'https://example.com/alltoowell.mp3'),
    -- Тестовые данные для проверки поиска слов
    ('my own', 200, 5, 5, 'https://example.com/myown.mp3'),
    ('own my', 200, 6, 5, 'https://example.com/ownmy.mp3'),
    ('my', 200, 7, 5, 'https://example.com/my.mp3'),
    ('oh my god', 200, 8, 5, 'https://example.com/ohmygod.mp3'),
    ('myself', 200, 9, 5, 'https://example.com/myself.mp3'),
    ('by myself', 200, 10, 5, 'https://example.com/bymyself.mp3'),
    ('bemy self', 200, 11, 5, 'https://example.com/bemyself.mp3'),
    ('myself by', 200, 12, 5, 'https://example.com/myselfby.mp3'),
    ('by myself by', 200, 13, 5, 'https://example.com/bymyselfby.mp3'),
    ('beemy', 200, 14, 5, 'https://example.com/beemy.mp3'),
    ('premyne', 200, 15, 5, 'https://example.com/premyne.mp3')
ON CONFLICT DO NOTHING;

-- Вставка тестовых сборников
INSERT INTO Collection (Title, ReleaseYear, Description, CoverURL) VALUES 
    ('Best of Rock', 2020, 'Лучшие рок-композиции всех времен', 'https://example.com/bestrock.jpg'),
    ('Jazz Classics', 2019, 'Классические джазовые произведения', 'https://example.com/jazzclassics.jpg'),
    ('Pop Hits 2010s', 2021, 'Популярные хиты 2010-х годов', 'https://example.com/pop2010s.jpg'),
    ('Indie Mix 2020', 2020, 'Лучшие инди-треки 2020 года', 'https://example.com/indiemix.jpg'),
    ('Chart Toppers 2022', 2022, 'Хиты чартов 2022 года', 'https://example.com/chart2022.jpg')
ON CONFLICT DO NOTHING;

-- Вставка связей треков со сборниками
INSERT INTO TrackCollection (TrackID, CollectionID, OrderInCollection) VALUES 
    (1, 1, 1),  -- Come Together в Best of Rock
    (3, 1, 2),  -- Bohemian Rhapsody в Best of Rock
    (4, 2, 1),  -- So What в Jazz Classics
    (5, 3, 1),  -- Get Lucky в Pop Hits 2010s
    (6, 3, 2),  -- Shake It Off в Pop Hits 2010s
    (7, 4, 1),  -- Do I Wanna Know? в Indie Mix 2020
    (8, 4, 2),  -- R U Mine? в Indie Mix 2020
    (9, 5, 1),  -- Hello в Chart Toppers 2022
    (10, 5, 2), -- When We Were Young в Chart Toppers 2022
    (11, 5, 3)  -- bad guy в Chart Toppers 2022
ON CONFLICT DO NOTHING;

-- Проверка количества записей в таблицах
DO $$ 
DECLARE
    artist_count INT;
    genre_count INT;
    album_count INT;
    track_count INT;
    collection_count INT;
BEGIN
    SELECT COUNT(*) INTO artist_count FROM Artist;
    SELECT COUNT(*) INTO genre_count FROM Genre;
    SELECT COUNT(*) INTO album_count FROM Album;
    SELECT COUNT(*) INTO track_count FROM Track;
    SELECT COUNT(*) INTO collection_count FROM Collection;
    
    RAISE NOTICE '✅ Данные успешно загружены!';
    RAISE NOTICE '📊 Статистика:';
    RAISE NOTICE '   Исполнителей: %', artist_count;
    RAISE NOTICE '   Жанров: %', genre_count;
    RAISE NOTICE '   Альбомов: %', album_count;
    RAISE NOTICE '   Треков: %', track_count;
    RAISE NOTICE '   Сборников: %', collection_count;
END $$;