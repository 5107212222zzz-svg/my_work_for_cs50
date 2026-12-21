-- 10. Names of all directors who have directed a movie that got a rating of at least 9.0
-- love from GPT : 修改DIStINCT name ，这个关键词不能乱用，一定要考虑边界
SELECT DISTINCT name FROM people WHERE id IN (
    SELECT person_id FROM directors WHERE movie_id IN (
        SELECT movie_id FROM ratings WHERE rating >=9.0
    )
);