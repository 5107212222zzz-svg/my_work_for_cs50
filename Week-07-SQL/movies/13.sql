-- 13. Names of all people who starred in a movie in which Kevin Bacon also starred

SELECT name FROM people WHERE 
    id !=(SELECT id FROM people WHERE name ='Kevin Bacon' AND birth =1958)
    AND
    id IN (
    SELECT person_id FROM stars WHERE movie_id IN(
        SELECT movie_id FROM stars WHERE person_id =(
            SELECT id FROM people WHERE name ='Kevin Bacon' AND birth =1958
        )
    )
);
--先找到那部电影id，找到所有的starid ，IN其中的人名，要除去Bacon
-- help from cs50 duck : 当我想要精简一下代码，比如 name!='Kevin Bacon'
--让我意识到可能出错和稍微慢一点但正确（可能只是我看起来多了很多）
--后者才是更重要的
/*这是GPT给出的建议，但是有个问题是这里的是select所有的名字，是根据WHERE movie_id
进行筛选，加上join的做法使得某个人可能跟kevin合作几次
而且这里也不能用DISTINCT因为可能重名，
因此这里的嵌套根据人id列出更准确
写这一版会了AS和多层JOIN
SELECT name  FROM people AS p 
JOIN stars AS s ON p.id = s.person_id AND p.id !=(
    SELECT id FROM people WHERE name ='Kevin Bacon' AND birth =1958)
WHERE s.movie_id IN (
    SELECT movie_id FROM stars AS s2 WHERE 
        s2.person_id =(
    SELECT id FROM people WHERE name ='Kevin Bacon' AND birth =1958)
) ;
*/


/*发现这人有很多电影
排查报错，从里往外试错
SELECT movie_id FROM stars WHERE person_id =(
    SELECT id FROM people WHERE name='Kevin Bacon' AND birth=1958
);
*/