-- 9. Names of all people who starred in a movie released in 2004, ordered by birth year
-- love from GPT : 这里的SELECT后面不需要distinct因为这里的是从people里面找到id
-- 不可能出现重复
-- 列名带表名指向更强 
SELECT  people.name , people.id  FROM people WHERE id IN (
    SELECT person_id FROM stars WHERE movie_id IN (
        SELECT id FROM movies WHERE year =2004
    )
)
ORDER BY birth ;