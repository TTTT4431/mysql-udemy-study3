SELECT DATABASE();

USE day_4_9db;

DESCRIBE customers;

#IS NULL出ないと取り出せない
SELECT*FROM customers WHERE name IS NULL;

SELECT NULL=NULL;
SELECT NULL IS NULL;

#IS NOT NULL(NULLは使わないほうがいい)
SELECT*FROM customers WHERE name IS NOT NULL;

SELECT*FROM prefectures WHERE name IS NULL;

SELECT*FROM prefectures;

SELECT*FROM prefectures WHERE name IS NULL;

SELECT*FROM prefectures WHERE name="";

#BETWEEN, NOT BETWEEN
SELECT*FROM users WHERE age BETWEEN 5 AND 10;

#LIKE,NOT LIKE
SELECT*FROM users WHERE name LIKE "村％";#前方一致

SELECT*FROM users WHERE name LIKE "％三郎"#後方一致

SELECT*FROM users WHERE name LIKE "%ed%"#中間一致

SELECT*FROM prefectures WHERE name LIKE "福_県" ORDER BY name;#は任意の一文字
