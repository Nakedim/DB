USE ArtworkDB;


DROP TABLE IF EXISTS Entry;
DROP TABLE IF EXISTS Artwork;
DROP TABLE IF EXISTS Exhibition;
DROP TABLE IF EXISTS Artist;
DROP TABLE IF EXISTS Genre;


CREATE TABLE Artist(
    ArtistID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(30),
    Surname VARCHAR(30)
) AUTO_INCREMENT = 100;

CREATE TABLE Genre(
    GenreID INT AUTO_INCREMENT PRIMARY KEY,
    Description VARCHAR(30)
) AUTO_INCREMENT = 200;

CREATE TABLE Exhibition(
    ExhibitionID INT AUTO_INCREMENT PRIMARY KEY,
    Description VARCHAR(65)
) AUTO_INCREMENT = 400;


CREATE TABLE Artwork(
    ArtworkID INT AUTO_INCREMENT PRIMARY KEY,
    GenreID INT,
    ArtistID INT,
    Title VARCHAR(45) NOT NULL, -- Increased size slightly for safety
    CONSTRAINT fk_Genre FOREIGN KEY (GenreID) REFERENCES Genre(GenreID),
    CONSTRAINT fk_Artist FOREIGN KEY (ArtistID) REFERENCES Artist(ArtistID)
) AUTO_INCREMENT = 300;

CREATE TABLE Entry(
    EntryID INT AUTO_INCREMENT PRIMARY KEY,
    ArtworkID INT,
    ExhibitionID INT,
    CONSTRAINT fk_Artwork FOREIGN KEY (ArtworkID) REFERENCES Artwork(ArtworkID),
    CONSTRAINT fk_Exhibition FOREIGN KEY (ExhibitionID) REFERENCES Exhibition(ExhibitionID)
) AUTO_INCREMENT = 500;

INSERT INTO Artist(Name, Surname) VALUES
('Vasca', 'Da Gama'), ('Ranchel', 'Doe'), ('Mohammed', 'Davidson'), ('Naks','Van Whyk'), ('Joel','Van Whyk'),
('Thabo', 'Mokoena'), ('Sipho', 'Zulu'), ('Lindiwe', 'Sisulu'), ('Pieter', 'Botha'), ('Sarah', 'Smith'),
('John', 'Key'), ('Jane', 'Swan'), ('David', 'Beck'), ('Alan', 'Turing'), ('Grace', 'Hopper'),
('Ada', 'Lovelace'), ('Linus', 'Torvalds'), ('Tim', 'Cook'), ('Elon', 'Musk'), ('Nelson', 'Madiba'),
('Chris', 'Hani'), ('Desmond', 'Tutu'), ('Walter', 'Sisulu'), ('Oliver', 'Tambo'), ('Albertina', 'Sisulu');

INSERT INTO Genre(Description) VALUES 
('Wildlife'), ('Lifestyle'), ('Marine'), ('Abstract'), ('Portrait'),
('Landscape'), ('Still Life'), ('Modern'), ('Surrealism'), ('Historical'),
('Contemporary'), ('Cubism'), ('Impressionism'), ('Pop Art'), ('Minimalism'),
('Sculpture'), ('Graffiti'), ('Fantasy'), ('Digital'), ('Photography'),
('Concept Art'), ('Realism'), ('Fine Art'), ('Street Art'), ('Expressionism');

INSERT INTO Exhibition(Description) VALUES 
('Joburg Exh'), ('Polokwane Exh'), ('parys Exh'), ('Ixopo Exh'), ('Falsebay Exh'), 
('Lusikisiki Exh'), ('Musina Exh'), ('MmabothoExh'), ('Pokong Exh'), ('Nelspruit Exh'), 
('Durban Exh'), ('Somerset Exh'), ('Graskop Exh'), ('Marble Hall Exh'), ('Eastlondon Exh');

INSERT INTO Artwork(GenreID, ArtistID, Title) VALUES 
(200, 100, 'Lion pictures'),       (201, 101, 'DDF family'),         (202, 102, 'Azol pictures'), 
(203, 103, 'Rock pictures'),       (204, 104, 'Salma pictures'),      (205, 105, 'Cheetah pictures'), 
(206, 106, 'Nkworl family'),       (207, 107, 'Ital pictures'),       (208, 108, 'Animal pictures'), 
(209, 109, 'Lion pictures'),       (210, 110, 'Mongol pictures'),     (211, 111, 'Ngoad family'), 
(212, 112, 'Animal pictures'),     (213, 113, 'Animalistic pictures'),(214, 114, 'Pare pictures'), 
(215, 115, 'Jaguar pictures'),     (216, 116, 'Nkgok family'),        (217, 117, 'Asde pictures'), 
(218, 118, 'Lucks pictures'),      (219, 119, 'Snaks pictures'),      (220, 120, 'Mountain pictures'), 
(221, 121, 'Nkomo family'),        (222, 122, 'Animal pictures'),     (223, 123, 'Animal pictures'), 
(224, 124, 'Comp pictures');

INSERT INTO Entry(ArtworkID, ExhibitionID) VALUES 
(300, 400), 
(301, 401), 
(302, 402);
