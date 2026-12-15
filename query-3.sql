-- 1
SELECT concat(d.first_name, ' ', d.last_name) AS director, COUNT(DISTINCT m.genre_id) AS number_of_genres
FROM directors d 
JOIN movies m ON d.id = m.director_id
JOIN genres g ON m.genre_id = g.id
GROUP BY director

-- 2
SELECT concat(a.first_name, ' ', a.last_name) AS actor, COUNT(DISTINCT ma.role) AS number_of_roles
FROM actors a
JOIN movies_actors ma ON a.id = ma.actor_id
GROUP BY actor 
HAVING COUNT(ma.actor_id) > 5;

-- 3
SELECT concat(d.first_name, ' ', d.last_name) AS director, COUNT(m.id) as jumlah_movie
FROM directors d
JOIN movies m ON d.id = m.director_id
GROUP BY director
ORDER BY jumlah_movie DESC
LIMIT 1

-- 4
SELECT extract(
year FROM release_date) AS year, COUNT(id) AS jumlah_movie
FROM movies
GROUP BY year
ORDER BY jumlah_movie DESC
LIMIT 1

-- 5
SELECT m.title AS title, STRING_AGG(a.first_name || ' ' || a.last_name, ', ') AS actors
FROM movies m
JOIN movies_actors ma ON m.id = ma.movie_id
JOIN actors a ON ma.actor_id = a.id
GROUP BY title