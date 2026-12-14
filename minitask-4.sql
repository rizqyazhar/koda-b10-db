SELECT title, release_date, rating FROM movies
WHERE extract(
  year
  FROM
    release_date
) > 2000

SELECT first_name, last_name FROM actors
WHERE lower(first_name) LIKE '%s'

SELECT title, release_date, rating FROM movies
WHERE rating BETWEEN 5 AND 7 AND extract(
  year
  FROM
    release_date
) BETWEEN 2004 AND 2006

SELECT title, release_date, rating FROM movies 
WHERE rating = 6