INSERT INTO Performers (name) VALUES
('Skillet'),
('Eminem'),
('Imagine Dragons'),
('Post Malone');

INSERT INTO Genres (name) VALUES
('Rock'),
('Rap'),
('Pop music');

INSERT INTO Performer_Genres (performer_id, genre_id) VALUES
(1, 1), 
(2, 2), 
(3, 3), 
(4, 1), 
(4, 2); 

INSERT INTO Albums (title, release_year) VALUES
('Invincible', 2000),
('Curtain Call: The Hits', 2005),
('Eminem Presents: The Re-Up', 2007),
('Night Visions', 2012);

INSERT INTO Album_Performers (album_id, performer_id) VALUES
(1, 1), 
(2, 2), 
(3, 2),
(4, 3); 

INSERT INTO Tracks (title, duration, album_id) VALUES
('The One', 247, 1),
('Rest', 209, 1),
('My Name Is', 257, 2),
('Stan', 386, 2),
('Jimmy Crack Corn', 212, 3),
('Radioactive', 184, 4),
('Demons', 155, 4);

INSERT INTO Compilations (name, release_year) VALUES
('Compilation One', 2000),
('Compilation Two', 2005),
('Compilation Three', 2012),
('Compilation Four', 2020);

INSERT INTO Compilation_Tracks (compilation_id, track_id) VALUES
(1, 1),
(1, 3),
(2, 2),
(2, 4),
(3, 5),
(4, 6);