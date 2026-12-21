-- 7. All m and r from 2010, in decreasing order by rating (alphabetical for those with same rating)
-- help from ai : 采取GPT 使用别名的建议，我是从后往前修改的
SELECT m.title ,r.rating FROM m AS m
JOIN r AS r ON m.id = r.movie_id 
WHERE m.year=2010 ORDER BY r.rating DESC ,m.title ;
