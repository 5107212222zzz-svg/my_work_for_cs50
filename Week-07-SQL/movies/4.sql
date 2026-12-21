-- 4. Number of movies with a 10.0 rating
-- love from ai :直接从rating表里统计就可以了
SELECT COUNT (movie_id) FROM ratings WHERE rating=10.0;


/*
SELECT COUNT(id) FROM movies WHERE id IN ( 
    SELECT movie_id FROM ratings WHERE rating=10.0);
*/