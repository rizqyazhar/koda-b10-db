CREATE TABLE genres (
  id SERIAL,
  name VARCHAR(100) NOT NULL,
  PRIMARY KEY (id)
);

insert into genres (id, name) values (8, 'Drama');
insert into genres (id, name) values (7, 'Comedy|Crime');
insert into genres (id, name) values (10, 'Adventure|Musical');
insert into genres (id, name) values (5, 'Comedy|Crime');
insert into genres (id, name) values (8, 'Comedy|Romance');
insert into genres (id, name) values (9, 'Drama');
insert into genres (id, name) values (5, 'Documentary');
insert into genres (id, name) values (9, 'Drama|Romance');
insert into genres (id, name) values (2, 'Drama');
insert into genres (id, name) values (9, 'Action|Crime|Drama|Sci-Fi|Thriller');

CREATE TABLE actors (
  id SERIAL,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) not NULL,
  PRIMARY KEY (id)
); 

insert into actors (id, first_name, last_name) values (1, 'Taryn', 'Wathan');
insert into actors (id, first_name, last_name) values (2, 'Pedro', 'Wasbrough');
insert into actors (id, first_name, last_name) values (3, 'Rutger', 'McReynold');
insert into actors (id, first_name, last_name) values (4, 'Franciskus', 'Bigly');
insert into actors (id, first_name, last_name) values (5, 'Shari', 'Girardin');
insert into actors (id, first_name, last_name) values (6, 'Pepi', 'Clews');
insert into actors (id, first_name, last_name) values (7, 'Meara', 'Coton');
insert into actors (id, first_name, last_name) values (8, 'Bron', 'Pay');
insert into actors (id, first_name, last_name) values (9, 'Padraic', 'Girodias');
insert into actors (id, first_name, last_name) values (10, 'Dayle', 'D''Oyly');

CREATE TABLE directors (
  id SERIAL,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) not NULL,
  PRIMARY KEY (id)
);

insert into directors (id, first_name, last_name) values (1, 'Monica', 'Bowering');
insert into directors (id, first_name, last_name) values (2, 'Delcina', 'Stockdale');
insert into directors (id, first_name, last_name) values (3, 'Doro', 'Melvin');
insert into directors (id, first_name, last_name) values (4, 'Fairfax', 'Branwhite');
insert into directors (id, first_name, last_name) values (5, 'Haze', 'Yellowlea');
insert into directors (id, first_name, last_name) values (6, 'Katerine', 'Wiltshier');
insert into directors (id, first_name, last_name) values (7, 'Krishna', 'Chimes');
insert into directors (id, first_name, last_name) values (8, 'Teena', 'Fahrenbacher');
insert into directors (id, first_name, last_name) values (9, 'Kellie', 'Goskar');
insert into directors (id, first_name, last_name) values (10, 'Venita', 'O''Fergus');

CREATE TABLE movies (
  id SERIAL,
  title VARCHAR(100) NOT NULL,
  release_date TIMESTAMP NOT NULL,
  rating INT NOT NULL,
  director_id INT NOT NULL,
  genre_id INT NOT NULL,
  PRIMARY KEY (id),
  FOREIGN KEY (director_id) REFERENCES directors (id),
  FOREIGN KEY (genre_id) REFERENCES genres (id)
);

INSERT INTO movies
(id, title, release_date, rating, director_id, genre_id)
VALUES
(1, 'The Last Promise', '2020-01-15 10:00:00', 8, 1, 8),
(2, 'Midnight Laugh', '2019-03-22 12:30:00', 7, 2, 7),
(3, 'Adventure of Dreams', '2021-06-10 09:15:00', 9, 3, 10),
(4, 'The Hidden Truth', '2018-08-17 14:00:00', 8, 4, 5),
(5, 'Love in December', '2022-02-14 16:45:00', 9, 5, 8),
(6, 'Broken Memories', '2017-11-05 11:20:00', 7, 6, 9),
(7, 'Our Planet', '2023-04-20 08:00:00', 10, 7, 5),
(8, 'Forever Together', '2020-09-12 13:30:00', 8, 8, 9),
(9, 'Silent Tears', '2016-12-25 15:00:00', 9, 9, 2),
(10, 'Cyber Revolution', '2024-07-19 19:00:00', 10, 10, 9);

CREATE TABLE movie_actors (
  movie_id INT NOT NULL,
  actor_id INT NOT NULL,
  role VARCHAR(100),
  FOREIGN KEY (movie_id) REFERENCES movies (id),
  FOREIGN KEY (actor_id) REFERENCES actors (id)
);

INSERT INTO movie_actors (movie_id, actor_id, role)
VALUES
(1, 1, 'Sarah Anderson'),
(1, 2, 'John Miller'),
(1, 3, 'David Wilson'),
(2, 4, 'Michael Brown'),
(2, 5, 'Emma Johnson'),
(3, 6, 'Alex Carter'),
(3, 7, 'Sophia Taylor'),
(3, 8, 'James White'),
(4, 9, 'Daniel Smith'),
(4, 10, 'Olivia Martin'),
(5, 1, 'Anna Williams'),
(5, 5, 'Robert Davis'),
(5, 9, 'Emily Clark'),
(6, 2, 'Lucas Moore'),
(6, 6, 'Grace Hall'),
(7, 3, 'Narrator'),
(7, 7, 'Researcher'),
(8, 4, 'William Scott'),
(8, 8, 'Charlotte Lewis'),
(9, 5, 'Jessica Turner'),
(9, 10, 'Thomas Walker'),
(10, 1, 'Commander Sarah'),
(10, 2, 'Agent Mark'),
(10, 3, 'Dr. Victor'),
(10, 4, 'Cyber Hacker');

SELECT m.title, g.name AS genre, CONCAT(d.first_name, ' ',d.last_name) AS director
FROM movies m 
JOIN directors d ON m.id = d.id
JOIN genres g ON d.id = g.id
LIMIT 50;

SELECT CONCAT(a.first_name, ' ', a.last_name) AS actor,
ma.role AS role, m.title AS movie
FROM actors a
JOIN movie_actors ma ON a.id = ma.actor_id
JOIN movies m ON ma.actor_id = m.id;