--Задание №2

SELECT title, duration
FROM Tracks
WHERE duration = (SELECT MAX(duration) FROM Tracks);

SELECT title
FROM Tracks
WHERE duration >= 210;

SELECT name
FROM Compilations
WHERE release_year BETWEEN 2018 AND 2020;

SELECT name
FROM Performers
WHERE name NOT LIKE '% %';

SELECT title
FROM Tracks
WHERE 
  (
    title ILIKE 'my %' OR
    title ILIKE '% my' OR
    title ILIKE '% my %' OR
    title ILIKE 'my'
  )
OR
  (
    title ILIKE 'мой %' OR
    title ILIKE '% мой' OR
    title ILIKE '% мой %' OR
    title ILIKE 'мой'
  );

--Задание №3

SELECT g.name AS genre_name, COUNT(pg.performer_id) AS performer_count
FROM Genres g
LEFT JOIN Performer_Genres pg ON g.genre_id = pg.genre_id
GROUP BY g.genre_id, g.name;

INSERT INTO Albums (title, release_year) VALUES ('Hollywoods Bleeding', 2020);
INSERT INTO Album_Performers (album_id, performer_id) VALUES (5, 4);
INSERT INTO Tracks (title, duration, album_id) VALUES ('Circles', 200, 5);

SELECT COUNT(*) AS track_count
FROM Tracks t
JOIN Albums a ON t.album_id = a.album_id
WHERE a.release_year BETWEEN 2019 AND 2020;

SELECT a.title AS album_title, AVG(t.duration) AS avg_duration_seconds
FROM Albums a
JOIN Tracks t ON a.album_id = t.album_id
GROUP BY a.album_id, a.title;

SELECT p.name AS performer_name
FROM Performers p
WHERE p.performer_id NOT IN (
    SELECT ap.performer_id
    FROM Album_Performers ap
    JOIN Albums a ON ap.album_id = a.album_id
    WHERE a.release_year = 2020
);

SELECT DISTINCT c.name AS compilation_name
FROM Compilations c
JOIN Compilation_Tracks ct ON c.compilation_id = ct.compilation_id
JOIN Tracks t ON ct.track_id = t.track_id
JOIN Albums a ON t.album_id = a.album_id
JOIN Album_Performers ap ON a.album_id = ap.album_id
JOIN Performers p ON ap.performer_id = p.performer_id
WHERE p.name = 'Eminem';