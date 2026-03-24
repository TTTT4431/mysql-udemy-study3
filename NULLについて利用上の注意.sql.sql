USE day_4_9db;

SELECT DATABASE();

DESCRIBE customers;
#IN + NULL →　NULLは（）の中に置かずに、外に置きましょう。　正解　→　IS　NULL
SELECT * FROM customers WHERE name IN ("河野 文典", "稲田 季雄")OR name IS NULL;

#NOT IN
SELECT * FROM customers WHERE name NOT IN ("河野 文典", "稲田 季雄");

#NOT IN　→　name!="河野 文典" name!="稲田 季雄" name!=NULL

#ALL カッコ内でNULLを弾く　→　NOT　NULL
#customersのテーブルからid<10の人の誕生日よりも古い誕生日の人をusersから取り出すSQL
SELECT*FROM users WHERE birth_day <= ALL(SELECT birth_day FROM customers WHERE id < 10 AND birth_day IS NOT NULL)

#ALL,INの場合はNULLには気をつけましょう
