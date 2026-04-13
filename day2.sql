DROP DATABASE IF EXISTS dql_db;
# 创建库
CREATE DATABASE IF NOT EXISTS dql_db;
# 使用库
USE dql_db;

# 创建表: create table 表名(字段名 字段类型 [约束],...);
# 建测试表
drop table if EXISTS products;
CREATE TABLE IF NOT EXISTS products
(
    id          INT PRIMARY KEY AUTO_INCREMENT, -- 商品ID
    name        VARCHAR(24)    NOT NULL,        -- 商品名称
    price       DECIMAL(10, 2) NOT NULL,        -- 商品价格
    score       DECIMAL(5, 2),                  -- 商品评分，可以为空
    is_self     VARCHAR(8),                     -- 是否自营
    category_id INT                             -- 商品类别ID
);

drop table if EXISTS category;
CREATE TABLE IF NOT EXISTS category
(
    id   INT PRIMARY KEY AUTO_INCREMENT, -- 商品类别ID
    name VARCHAR(24) NOT NULL            -- 类别名称
);

# 插入数据: insert into 表名 (字段名,字段名) values(字段值,字段值),(字段值,字段值);
# 添加测试数据
INSERT INTO category
VALUES (1, '手机'),
       (2, '电脑'),
       (3, '美妆'),
       (4, '家居');

INSERT INTO products
VALUES (1, '华为Mate50', 5499.00, 9.70, '自营', 1),
       (2, '荣耀80', 2399.00, 9.50, '自营', 1),
       (3, '荣耀80', 2199.00, 9.30, '非自营', 1),
       (4, '红米note 11', 999.00, 9.00, '非自营', 1),
       (5, '联想小新14', 4199.00, 9.20, '自营', 2),
       (6, '惠普战66', 4499.90, 9.30, '自营', 2),
       (7, '苹果Air13', 6198.00, 9.10, '非自营', 2),
       (8, '华为MateBook14', 5599.00, 9.30, '非自营', 2),
       (9, '兰蔻小黑瓶', 1100.00, 9.60, '自营', 3),
       (10, '雅诗兰黛粉底液', 920.00, 9.40, '自营', 3),
       (11, '阿玛尼红管405', 350.00, NULL, '非自营', 3),
       (12, '迪奥996', 330.00, 9.70, '非自营', 3);

# 操作表的前提先有库并使用他
# 基础查询格式
# 查询所有信息
SELECT * FROM  products;
# 和上述功能相同，推荐上述，查询所有信息可以用*代替
SELECT id, name, price, score, is_self, category_id FROM products;
# 查看所有商品的名称和价格
SELECT name, price FROM products;
# 查看所有商品名称和价格，要求给字段名起别名展示，临时展示
# 其中 AS 都可以省略
# 别名仅在「当前 SQL 语句的执行周期内」有效
SELECT name AS na, price AS pr FROM products;
SELECT name n, price p FROM products;
# 查看所有商品名称和价格，要求给表名起别名展示
SELECT name, price FROM products AS pr;
SELECT name, price FROM products AS p;
# 如果给表起了别名，必须用别名调用
SELECT name, price FROM products p;
SELECT p.name, p.price FROM products p;# 跟上述功能一样，具体在多个表中更有体现
# 查看所有分类编号，要求去重展示
SELECT DISTINCT category_id FROM products;

# 查询所有“自营”的商品
SELECT * FROM products WHERE is_self='自营';
# 查询评分在“9.50(不含)以上的商品”
SELECT * FROM products WHERE score > 9.5;
# 查询评分在“9.50(含)以上的商品”
SELECT * FROM products WHERE score >= 9.5;
# 查询价格在520(不含)以下的商品
SELECT * FROM products WHERE price < 520;
# 查询价格在999(含)以下的商品
SELECT * FROM products WHERE price <= 520;
# 查询评分不等于9.30的商品
SELECT * FROM products WHERE score <> 9.3;
SELECT * FROM products WHERE price != 9.3;
# 2. 逻辑运算符
# 查询价格 大于等于2000并且小于等于4000
SELECT * FROM products WHERE price >=2000 AND price <= 4000;
SELECT * FROM products WHERE price BETWEEN 2000 AND 4000;
# 查询价格在999，2199，4199的商品
SELECT * FROM products WHERE price=999 OR price=2199 OR price=4199;
SELECT * FROM products WHERE price IN(999, 2199, 4199);
# 查询价格不在2000到4000之间的商品
SELECT * FROM products WHERE NOT price BETWEEN 2000 AND 4000;
SELECT * FROM products WHERE NOT price >= 2000 OR NOT price <=4000;
SELECT * FROM products WHERE NOT (price >= 2000 AND price <=4000);
SELECT * FROM products WHERE price < 2000 OR price > 4000;


# 需求1: 查询商品价格在1000(含)到3000(含)之间的商品信息
SELECT * FROM products WHERE price BETWEEN 1000 AND 3000;
SELECT * FROM products WHERE price > 1000 AND price < 3000;
# 需求2: 查询商品不在1000到3000之间的商品
SELECT * FROM products WHERE NOT price BETWEEN 1000 AND 3000;
SELECT * FROM products WHERE price < 1000 OR price > 3000;
SELECT * FROM products WHERE NOT price >= 1000 OR NOT price <= 3000;
SELECT * FROM products WHERE NOT (price >= 1000 AND price <= 3000);
# 需求3: 查询价格是999或者2199或者2399的商品
SELECT * FROM products WHERE price IN (999, 2199, 2399);
SELECT * FROM products WHERE price = 999 OR price = 2199 OR price = 2399;
# 需求4: 查询商品是'华为Mate50'或者'荣耀80'的商品
SELECT * FROM products WHERE name = '华为Mate50' OR name = '荣耀80';
SELECT * FROM products WHERE name IN('华为Mate50', '荣耀80');

-- 关键字: like   符号 %:任意多个字符  _:任意1个字符
-- 需求1: 查询商品名称以'华'开头的商品信息
SELECT * FROM products WHERE name LIKE '华%';
-- 需求2: 查询商品名称以'华'开头并且8个字符的商品信息
SELECT * FROM products WHERE name LIKE '华_______';
-- 需求3: 查询商品名称以'66'结尾商品信息
SELECT * FROM products WHERE name LIKE '%66';
-- 需求4: 查询商品名称中包含'兰'字的商品信息
SELECT * FROM products WHERE name LIKE '%兰%';
-- 需求5: 查询商品名称中第3个字是'兰'字的商品信息
SELECT * FROM products WHERE name LIKE '__兰%';

-- 查询没有评分的商品
SELECT * FROM products WHERE score IS NULL;
-- 查询有评分的商品信息
SELECT * FROM products WHERE score IS NOT NULL;
-- 注意null没有任何意义。
INSERT INTO products(name,price) VALUES('测试',22);
INSERT INTO products(name,price) VALUES('',21);
INSERT INTO products(name,price) VALUES('null',21);
SELECT * FROM products;
DELETE FROM products WHERE id IN(13,14,15);
DELETE FROM products WHERE products.is_self IS NULL;

# 查询所有商品价格降序排序
SELECT * FROM products ORDER BY price DESC;
# 查询所有商品价格升序排序
SELECT * FROM products ORDER BY price;
# 按照字符串是自然顺序的升序降序
# 查询所有商品，按照是否自营默认排序，再按价格从低到高
SELECT * FROM products ORDER BY is_self,price;
# 查询价格高于2000的商品，并按照价格降序排序
SELECT * FROM products WHERE price > 2000 ORDER BY price DESC;
# 有评分的商品降序排序
SELECT * FROM products WHERE score IS NOT NULL ORDER BY score DESC;
# 聚合函数SUM()、AVG()、COUNT()、MAX()、MIN()
# 对商品评分进行计数，求最大值、求和、求平均
SELECT COUNT(*) 总个数,
       MIN(score) 最小评分,
       MAX(score) 最大评分,
       SUM(score) 评分总和,
       AVG(score) 平均评分
FROM products;

#count(1)在每一行都写个1，数1有几个
SELECT COUNT(*) FROM products;
SELECT COUNT(1) FROM products;
SELECT COUNT(0) FROM products;
SELECT COUNT('zhangsan') FROM products;
SELECT COUNT(12) FROM products;


SELECT AVG(score) FROM products WHERE is_self='非自营';
# 统计有评分的商品个数
SELECT COUNT(score) FROM products;
# 和上述一样
SELECT COUNT(*) FROM products WHERE score IS NOT NULL;

# 不用分组关键字的前提：求各个分类的商品个数
SELECT category_id,COUNT(*) FROM products WHERE category_id=1;
SELECT category_id,COUNT(*) FROM products WHERE category_id=2;
SELECT category_id,COUNT(*) FROM products WHERE category_id=3;

# 使用分组关键字：求各个分类的商品个数,GROUP BY和SELECT后的字段名是一样的
SELECT category_id,COUNT(*) FROM products GROUP BY category_id;
SELECT is_self,COUNT(*) FROM products GROUP BY is_self;
SELECT category_id,count(*) FROM products GROUP BY category_id;

# 求各个分类商品中的最高价格
SELECT category_id, MAX(price) FROM products GROUP BY category_id;
# 求各个分类中，自营和非自营的平均价格
SELECT category_id, is_self, AVG(price) FROM products GROUP BY category_id, is_self;
SELECT category_id, is_self, COUNT(price) FROM products GROUP BY category_id, is_self;
# where和having的核心区别？where后跟非聚合条件，having后跟聚合条件（它也能跟非聚合条件，但不建议）
# 统计自营商品中，各个分类的平均价格，最后筛选出平均价格大于2000的分类信息。
SELECT category_id, AVG(price) FROM products WHERE is_self= '自营' GROUP BY category_id HAVING avg(price)>2000;
# 不推荐
SELECT category_id, AVG(price) FROM products GROUP BY category_id,is_self HAVING is_self='自营' AND AVG(price)>2000;

SELECT category_id, AVG(score) FROM products GROUP BY category_id HAVING AVG(score)>9.5;
# LIMIT查询
# 应用场景：topN问题，求前几
# 需求：查询商品价格最高的三个商品
SELECT * FROM products ORDER BY price DESC LIMIT 0,3;
# 从0开始，0可以省略
SELECT * FROM products ORDER BY price DESC LIMIT 3;
# 应用场景：分页问题，找第几页的数据
# 假设每页展示4条，一次求第1，2，3页的数据
SELECT * FROM products LIMIT 0,4;  # 第一页数据
SELECT * FROM products LIMIT 4,4;  # 第二页数据
SELECT * FROM products LIMIT 8,4;  # 第三页数据

create table student(
    id int primary key auto_increment not null,
    stuno varchar(20),
    name varchar(20),
    chinese double,
    english double,
    math double
);

INSERT INTO student(id, stuno,name, chinese, english, math)
VALUES (1, '20210908001','张王明', 89, 78, 90),
       (2, '20210908002', '李进', 67, 53, 95),
       (3, '20210908003', '王俊', 87, 78, 77),
       (4, '20210908004', '李云云', 80, 98, 92),
       (5, '20210908005', '谢来财', 82, 84, 67),
       (6, '20210908006', '张进宝', 55, 85, 89),
       (7, '20210908007', '黄蓉儿', 79, 86, 90),
       (8, '20210908008', '刘小雪', 71, 90, 91),
       (9, '20210908009', '夏金章', 89, 91, 96),
       (10, '20210908010', '杨洋', 83, 65, 90);
# 查询表中所有学生的信息；
SELECT * FROM student;

# 查询表中所有学生的姓名和对应的英语成绩；
SELECT name,english FROM student;
# 过滤数据表中，语文成绩值的重复数据；
SELECT DISTINCT chinese FROM student;
# 统计每个学生的总分；
SELECT name, (chinese+english+math) AS total_grade FROM student;
# 在所有学生总分数上加10分特长分；
SELECT name, (chinese+english+math+10) AS all_grade FROM student;
# 查询英语成绩大于90分的同学；
SELECT name,english FROM student WHERE english>90;
# 查询总分大于200分的所有同学；
SELECT name, (chinese+english+math) AS total_grade FROM student WHERE (chinese+english+math)>200;
# 查询英语分数在 80－90之间的同学；
SELECT name,english FROM student WHERE english BETWEEN 80 AND 90;
# 查询英语分数不在 80－90之间的同学；
SELECT name,english FROM student WHERE english NOT BETWEEN 80 AND 90;
# 查询数学分数为89,90,91的同学；
SELECT name, math FROM student WHERE math IN(89,90,91);
#查询所有姓李的学生英语成绩；
SELECT name,english FROM student WHERE name LIKE '李%';
# 查询数学分80并且语文分80的同学；
SELECT name, math,chinese FROM student WHERE math=80 AND chinese=80;
# 询英语80或者总分200的同学。
SELECT name, english, (chinese+math+english) total_grade FROM student WHERE english=80 OR (chinese+math+english)=200;

use db_hw2;
DROP TABLE students;
create table students (
    studentNo int  primary key auto_increment ,
    name varchar(100),
    sex varchar(100),
    hometown varchar(100),
    age int,
    class_id int ,
    card varchar(100)
);

INSERT INTO students(name, sex, hometown, age, class_id, card) VALUES
('王昭君', '女', '北京', 20, 1, '340322199001247654'),
('诸葛亮', '男', '上海', 18, 2, '340322199002242354'),
('张飞', '男', '南京', 24, 3, '340322199003247654'),
('白起', '男', '安徽', 22, 4, '340322199005247654'),
('大乔', '女', '天津', 19, 3, '340322199004247654'),
('百里玄策', '男', '山西', 20, 2, '340322199007247654'),
('孙尚香', '女', '河北', 18, 1, '340322199006247654'),
('小乔', '女', '河南', 15, 3, null),
('百里守约', '男', '湖南', 21, 1, ''),
('妲己', '女', '广东', 26, 2, '340322199607247654'),
('李白', '男', '北京', 30, 4, '340322199005267754'),
('孙膑', '男', '新疆', 26, 3, '340322199000297655');
#1. 查询学生"百里守约"的基本信息
SELECT * FROM students WHERE name = '百里守约';
# 2. 查询学生"百里守约"或”百里玄策”的基本信息
SELECT * FROM students WHERE name = '百里守约' OR name='百里玄策';
# 3. 查询姓"张"学生的姓名，年龄，班级
SELECT name, age, class_id FROM students WHERE name LIKE '张%';
#4. 查询姓名中含有"约"字的学生的基本信息
SELECT name, age, class_id FROM students WHERE name LIKE '%约%';
#5. 查询姓名长度为三个字，姓“孙”的学生的学号，姓名，年龄，班级，身份证号
SELECT studentNo, name, age, class_id, card FROM students WHERE name LIKE '孙__';
#6. 查询姓"百"或者姓”孙”的学生的基本信息
SELECT * FROM students WHERE name LIKE '孙%' OR name LIKE '百%';
#7. 查询姓"百"并且家乡是"山西"的学生信息
SELECT * FROM students WHERE name LIKE '百%' AND hometown='山西';
#8. 查询家乡是"北京"、"新疆"、"山东"、"上海"的学生的信息
SELECT * FROM students WHERE hometown IN('北京','新疆','山东','上海');
#9. 查询姓"孙"，但是家乡不是"河北"的学生信息
SELECT * FROM students WHERE name LIKE '孙%' AND hometown != '河北';
# 10. 查询家乡不是"北京"、"新疆"、"山东"、"上海"的学生的信息
SELECT * FROM students WHERE hometown NOT IN('北京','新疆','山东','上海');
# 11. 查询全部学生信息，并按照“性别”排序
SELECT * FROM students ORDER BY sex;
#12. 查询所有男生，并按年龄升序排序
SELECT * FROM students ORDER BY age;
# 13. 统计共有多少个学生
SELECT count(*) FROM students;
SELECT count(1) FROM students;
SELECT count(studentno) FROM students;
#14. 统计年龄大于20岁的学生有多少个
SELECT count(studentno) FROM students WHERE age > 20;
#15. 统计男生的平均年龄
SELECT avg(age) FROM students WHERE sex='男';
#16. 查询1班学生中的最大年龄是多少
SELECT MAX(age) FROM students WHERE class_id=1;
SELECT name, age FROM students WHERE class_id=1 ORDER BY age DESC LIMIT 1;
#17. 统计2班男女生各有多少人
SELECT sex, count(studentno) FROM students WHERE class_id=2 GROUP BY sex;
SELECT sex, count(*) FROM students WHERE class_id=2 GROUP BY sex;
#18. 查询年龄最小的学生的全部信息
# 不考虑并列情况
SELECT * FROM students ORDER BY age LIMIT 1;
SELECT * FROM students WHERE age=(SELECT MIN(age) FROM students);   # 考虑并列
SELECT * FROM
             (SELECT *, rank() OVER (ORDER BY age) AS  r2 FROM  students) r
WHERE r2=1;

CREATE TABLE emp(
    empno		INT,
    ename		VARCHAR(50),
    job		VARCHAR(50),
    mgr		INT, -- 上级领导编号
    hiredate	DATE,-- 入职日期
    sal		INT,
    comm		INT, -- 奖金
    deptno		INT  --  部门编号
) ;
INSERT INTO emp VALUES(7369,'SMITH','CLERK',7902,'1980-12-17',800,NULL,20),(7499,'ALLEN','SALESMAN',7698,'1981-02-20',1600,300,30),(7521,'WARD','SALESMAN',7698,'1981-02-22',1250,500,30),(7566,'JONES','MANAGER',7839,'1981-04-02',2975,NULL,20),(7654,'MARTIN','SALESMAN',7698,'1981-09-28',1250,1400,30),(7698,'BLAKE','MANAGER',7839,'1981-05-01',2850,NULL,30),(7782,'CLARK','MANAGER',7839,'1981-06-09',2450,NULL,10),(7788,'SCOTT','ANALYST',7566,'1987-04-19',3000,NULL,20),(7839,'KING','PRESIDENT',NULL,'1981-11-17',5000,NULL,10),(7844,'TURNER','SALESMAN',7698,'1981-09-08',1500,0,30),(7876,'ADAMS','CLERK',7788,'1987-05-23',1100,NULL,20),(7900,'JAMES','CLERK',7698,'1981-12-03',950,NULL,30),(7902,'FORD','ANALYST',7566,'1981-12-03',3000,NULL,20),(7934,'MILLER','CLERK',7782,'1982-01-23',1300,NULL,10);

-- 1、按员工编号升序排列不在10号部门工作的员工信息
SELECT * FROM emp WHERE deptno != 10 ORDER BY empno ;
SELECT * FROM emp WHERE deptno != 10 ORDER BY empno;
-- 2、求每个部门的平均薪水
SELECT deptno, AVG(sal) FROM emp GROUP BY deptno;
SELECT deptno,AVG(sal) FROM emp GROUP BY  deptno ORDER BY AVG(sal);
-- 3、求各个部门的最高薪水
SELECT deptno, MAX(sal) FROM emp GROUP BY deptno;

SELECT DISTINCT
    deptno,
    MAX(sal) OVER(PARTITION BY deptno) max_sal
    FROM emp;
-- 4、求每个部门每个岗位的最高薪水
SELECT deptno, job, MAX(sal) FROM emp GROUP BY deptno, job;
SELECT DISTINCT
    deptno,
    job,
    MAX(sal) OVER(PARTITION BY deptno,job) max_sal
FROM emp;
-- 5、求平均薪水大于2000的部门编号
SELECT deptno, AVG(sal) FROM emp GROUP BY deptno HAVING AVG(sal)>2000;

-- 6、将部门平均薪水大于1500的部门编号列出来，按部门平均薪水降序排列
SELECT deptno, AVG(sal) FROM emp GROUP BY deptno HAVING AVG(sal)>1500 ORDER BY AVG(sal) DESC;
SELECT * FROM emp
-- 7、查询姓名第二个字母不是”A”且薪水大于800元的员工信息，按年薪降序排列
SELECT *,sal*12+ifnull(comm,0) FROM emp WHERE ename NOT LIKE '_A%' AND sal>800 ORDER BY sal*12+ifnull(comm,0) DESC;
SELECT *,sal*12+ifnull(comm,0) FROM emp WHERE ename NOT LIKE '_A%' AND sal>800 ORDER BY sal*12+if(comm IS NULL,0,comm) DESC;
SELECT *,sal*12+ifnull(comm,0) FROM emp WHERE ename NOT LIKE '_A%' AND sal>800 ORDER BY sal*12+CASE
                                                                                                WHEN comm IS NULL THEN 0
                                                                                                ELSE comm
                                                                                                END DESC;
# 练习：给每个员工添加薪资等级：高（4000~5000）、中（3000~4000）、低（<3000）
SELECT ename,sal,
       CASE
           WHEN sal BETWEEN 4000 AND 5000 THEN '高'
           WHEN sal BETWEEN 3000 AND 3999 THEN '中'
           WHEN sal BETWEEN 0 AND 2999 THEN '低'
           ELSE '薪资有误'
       END 薪资等级
FROM emp;

# 一般不改原来的表：创建新的表存储每个员工的薪资等级表
CREATE TABLE sal_level
SELECT ename,sal,
       CASE
           WHEN sal BETWEEN 4000 AND 5000 THEN '高'
           WHEN sal BETWEEN 3000 AND 3999 THEN '中'
           WHEN sal BETWEEN 0 AND 2999 THEN '低'
           ELSE '薪资有误'
       END 薪资等级
FROM emp;

# 创建小于8000薪资的员工
DROP TABLE less_8;
CREATE TABLE less_8
SELECT deptno,ename,sal*12+ifnull(comm,0) 年薪 FROM emp WHERE ename NOT LIKE '_A%' AND sal>800 ORDER BY sal*12+CASE
                                                                                                WHEN comm IS NULL THEN 0
                                                                                                ELSE comm
                                                                                                END DESC;
# CONSTRAINT FOREIGN KEY(外键字段) REFERENCES 主表名（主键）


