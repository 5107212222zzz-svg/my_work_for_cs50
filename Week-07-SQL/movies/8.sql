-- 8. Names of people who starred in Toy Story
-- help from ai : 调整了缩进
SELECT name FROM people WHERE id IN (
    SELECT person_id FROM stars WHERE movie_id =(
        SELECT id FROM movies WHERE title ='Toy Story'));
-- 'Harry Potter and the Sorcerer''s Stone'
--发现这里的'转义符是''而且外面不能用"