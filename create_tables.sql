DROP TABLE IF EXISTS TrackCollection;
DROP TABLE IF EXISTS Track;
DROP TABLE IF EXISTS Collection;
DROP TABLE IF EXISTS AlbumArtist;
DROP TABLE IF EXISTS ArtistGenre;
DROP TABLE IF EXISTS Album;
DROP TABLE IF EXISTS Genre;
DROP TABLE IF EXISTS Artist;

CREATE TABLE Genre (
    GenreID SERIAL PRIMARY KEY,
    Name VARCHAR(100) NOT NULL UNIQUE,
    Description TEXT,
    CreatedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Artist (
    ArtistID SERIAL PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Bio TEXT,
    CreatedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Album (
    AlbumID SERIAL PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    ReleaseYear INT NOT NULL CHECK (ReleaseYear >= 1900 AND ReleaseYear <= EXTRACT(YEAR FROM CURRENT_DATE) + 1),
    CoverURL VARCHAR(500),
    CreatedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Track (
    TrackID SERIAL PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Duration INT NOT NULL CHECK (Duration > 0 AND Duration <= 3600),
    TrackNumber INT CHECK (TrackNumber > 0),
    AudioFileURL VARCHAR(500),
    AlbumID INT NOT NULL,
    CreatedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_track_album
        FOREIGN KEY (AlbumID) 
        REFERENCES Album(AlbumID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    CONSTRAINT unique_track_in_album 
        UNIQUE (AlbumID, TrackNumber)
);

CREATE TABLE Collection (
    CollectionID SERIAL PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    ReleaseYear INT NOT NULL CHECK (ReleaseYear >= 1900 AND ReleaseYear <= EXTRACT(YEAR FROM CURRENT_DATE) + 1),
    Description TEXT,
    CoverURL VARCHAR(500),
    CreatedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ArtistGenre (
    ArtistID INT NOT NULL,
    GenreID INT NOT NULL,
    AssignedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    PRIMARY KEY (ArtistID, GenreID),
    
    CONSTRAINT fk_artistgenre_artist
        FOREIGN KEY (ArtistID)
        REFERENCES Artist(ArtistID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    CONSTRAINT fk_artistgenre_genre
        FOREIGN KEY (GenreID)
        REFERENCES Genre(GenreID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE AlbumArtist (
    AlbumID INT NOT NULL,
    ArtistID INT NOT NULL,
    IsMainArtist BOOLEAN DEFAULT TRUE,
    JoinedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    PRIMARY KEY (AlbumID, ArtistID),
    
    CONSTRAINT fk_albumartist_album
        FOREIGN KEY (AlbumID)
        REFERENCES Album(AlbumID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    CONSTRAINT fk_albumartist_artist
        FOREIGN KEY (ArtistID)
        REFERENCES Artist(ArtistID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE TrackCollection (
    TrackID INT NOT NULL,
    CollectionID INT NOT NULL,
    AddedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    OrderInCollection INT CHECK (OrderInCollection > 0),
    
    PRIMARY KEY (TrackID, CollectionID),
    
    CONSTRAINT fk_trackcollection_track
        FOREIGN KEY (TrackID)
        REFERENCES Track(TrackID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    CONSTRAINT fk_trackcollection_collection
        FOREIGN KEY (CollectionID)
        REFERENCES Collection(CollectionID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    
    CONSTRAINT unique_order_in_collection 
        UNIQUE (CollectionID, OrderInCollection)
);

-- Индексы для таблицы Track
CREATE INDEX idx_track_album_id ON Track(AlbumID);
CREATE INDEX idx_track_title ON Track(Title);

-- Индексы для таблицы ArtistGenre
CREATE INDEX idx_artistgenre_artist_id ON ArtistGenre(ArtistID);
CREATE INDEX idx_artistgenre_genre_id ON ArtistGenre(GenreID);

-- Индексы для таблицы AlbumArtist
CREATE INDEX idx_albumartist_album_id ON AlbumArtist(AlbumID);
CREATE INDEX idx_albumartist_artist_id ON AlbumArtist(ArtistID);

-- Индексы для таблицы TrackCollection
CREATE INDEX idx_trackcollection_track_id ON TrackCollection(TrackID);
CREATE INDEX idx_trackcollection_collection_id ON TrackCollection(CollectionID);
CREATE INDEX idx_trackcollection_order ON TrackCollection(CollectionID, OrderInCollection);

-- Индексы для поиска
CREATE INDEX idx_artist_name ON Artist(Name);
CREATE INDEX idx_album_title ON Album(Title);
CREATE INDEX idx_album_year ON Album(ReleaseYear);
CREATE INDEX idx_collection_title ON Collection(Title);
CREATE INDEX idx_collection_year ON Collection(ReleaseYear);

-- Комментарии к таблицам
COMMENT ON TABLE Artist IS 'Хранит информацию о музыкальных исполнителях';
COMMENT ON TABLE Genre IS 'Справочник музыкальных жанров';
COMMENT ON TABLE Album IS 'Альбомы, выпущенные исполнителями';
COMMENT ON TABLE Track IS 'Музыкальные треки, принадлежащие альбомам';
COMMENT ON TABLE Collection IS 'Музыкальные сборники различных треков';
COMMENT ON TABLE ArtistGenre IS 'Связь многие-ко-многим между исполнителями и жанрами';
COMMENT ON TABLE AlbumArtist IS 'Связь многие-ко-многим между альбомами и исполнителями';
COMMENT ON TABLE TrackCollection IS 'Связь многие-ко-многим между треками и сборниками';

-- Комментарии к полям
COMMENT ON COLUMN Track.Duration IS 'Длительность трека в секундах';
COMMENT ON COLUMN Track.TrackNumber IS 'Порядковый номер трека в альбоме';
COMMENT ON COLUMN AlbumArtist.IsMainArtist IS 'TRUE если исполнитель основной, FALSE если участвовал как гость';
COMMENT ON COLUMN TrackCollection.OrderInCollection IS 'Порядковый номер трека в сборнике';

DO $$ 
BEGIN
    RAISE NOTICE '✅ Таблицы базы данных музыкального сервиса успешно созданы!';
END $$;