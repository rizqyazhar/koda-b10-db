SELECT m.title, g.name AS genre, CONCAT(d.first_name, ' ',d.last_name) AS director
FROM movies m 
JOIN directors d ON m.director_id = d.id
JOIN genres g ON m.genre_id = g.id
LIMIT 50;

SELECT CONCAT(a.first_name, ' ', a.last_name) AS actor,
ma.role AS role, m.title AS movie
FROM actors a
JOIN movies_actors ma ON a.id = ma.actor_id
JOIN movies m ON ma.movie_id = m.id;