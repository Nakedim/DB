USE ArtworkDB;


SELECT 
    a.Title AS 'Artwork Title',
    g.Description AS 'Genre',
    n.Name As 'Artist Name'
FROM Artwork a
JOIN Genre g ON a.GenreID = g.GenreID
JOIN Artist n ON a.ArtworkID = a.ArtworkID
