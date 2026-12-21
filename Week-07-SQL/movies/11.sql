-- 11. Titles of the five highest rated movies (in order) that Chadwick Boseman starred in, starting with the highest rated
-- help from cs50 duck :优化了筛选条件，澄清了筛选条件和连接条件
SELECT title FROM movies JOIN ratings ON movies.id = ratings.movie_id 
WHERE movies.id IN (
    SELECT movie_id FROM stars WHERE person_id = (
        SELECT id FROM people WHERE name = 'Chadwick Boseman'
    )
)
ORDER BY ratings.rating DESC LIMIT 5;


/*要想用到其他表的数据要用JOIN ，尽管我们都知道他又但不能直接用
比如：ORDER BY ratings.rating
SELECT title FROM movies WHERE id IN (
    SELECT  TOP 5 movie_id FROM stars WHERE person_id =(
        SELECT id FROM people WHERE name = 'Chadwick Boseman'
    )
    ORDER BY ratings.rating
) -- 这里我想的是找出所有电影再按评分找前五个，但是直接写order by 是错的
  --我应该把电影id和人物id和评分连接,SELECT 这个大表
*/
