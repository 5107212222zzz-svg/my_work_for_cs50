-- 12. Titles of all of movies in which both Jennifer Lawrence and Bradley Cooper starred
--help FOMR GPT :建议采用自联结的方式，注意取了别名后不要有模糊表名的错误
--这里直接炸出了数据库的错误，同一句行，movie_id person_id 出现两次
--导致结果多了
--这里COUNT(DISTINC person_id )可以解决
SELECT title FROM movies 
WHERE id IN (
    SELECT a.movie_id FROM stars AS a
    JOIN stars AS b ON a.movie_id=b.movie_id
    WHERE a.person_id =(
        SELECT id FROM people WHERE name ='Jennifer Lawrence')
        AND 
        b.person_id =(
        SELECT id FROM people WHERE name ='Bradley Cooper')
);

/*
SELECT title FROM movies WHERE id IN (
    SELECT movie_id FROM stars WHERE person_id IN (
        SELECT id FROM people WHERE name ='Jennifer Lawrence' OR name='Bradley Cooper'
    )  GROUP BY movie_id HAVING COUNT(DISTINCT person_id)=2
);
*/

/*
SELECT id FROM people WHERE name ='Jennifer Lawrence';
SELECT id FROM people WHERE name ='Bradley Cooper';
SELECT movie_id FROM star WHERE 
*/

/*
SELECT title FROM movies 
    WHERE COUNT (person_id) =2 FROM (
        SELECT movie_id FROM stars 
        WHERE
            person_id IN (
                SELECT id FROM people WHERE name ="Jennifer Lawrence" OR name='Bradley Cooper'
            ) ) 
        GROUP BY movie_id
*/





/*
SELECT title FROM movies WHERE id  IN (
        SELECT movie_id FROM stars 
        WHERE 
        person_id =(
            SELECT id FROM people WHERE name='Jennifer Lawrence'
    )
        AND
         movie_id IN (
        SELECT movie_id FROM stars WHERE person_id =(
            SELECT  id FROM people WHERE name='Bradley Cooper'
        )
    )
);
*/