# 创建数据库
CREATE DATABASE shop;
CREATE DATABASE shop1;
# 显示数据库
SHOW DATABASES;
# 使用数据库
USE shop;
# 查看当前数据库
SELECT DATABASE();
# 删除数据库
DROP DATABASE shop1;
SHOW DATABASES;

# 创建鞋子数据表
CREATE TABLE shoes(
    id INT,
    name VARCHAR(100),
    des VARCHAR(100)
);
# 创建衣服数据表
CREATE TABLE  clothes(
    cid INT,
    cname VARCHAR(100),
    price FLOAT
);
# 显示现有的数据表
SHOW TABLES ;
# 删除数据表
DROP TABLE clothes;
# 修改表名
RENAME TABLE shoes TO shoes11;
SHOW TABLES;

# 查看表中字段信息
DESC shoes11;
SHOW TABLES;

# 对数据列的增删改: ALTER TABLE 表名 ADD/DROP/CHANGE
# 增加
ALTER TABLE shoes11 ADD ranking INT;
DESC shoes11;
# 删除name列
ALTER TABLE shoes11 DROP name;
DESC shoes11;
# 修改列名
ALTER TABLE shoes11 CHANGE des des1 VARCHAR(200);
DESC shoes11;

# 增加数据
INSERT INTO shoes11(id, des1, ranking) VALUES(1, 'oaisuka', 18);
# 功能同上，shoes1后面没加括号的时候，代表全部字段
INSERT INTO shoes11(id, des1, ranking) VALUES(2, 'vshuail', 12);

# 修改数据
UPDATE shoes11 SET des1='SDBCIVUY' WHERE id=1;

# 删除数据
# 一般加WHERE条件，不然所有数据都会被删除
DELETE FROM shoes11 WHERE id=1;

CREATE TABLE dress(
    # 主键PRIMARY KEY，非空且唯一，一个表中只能有一个
    # AUTO_INCREMENT主键自增（自动增加）
    id INT PRIMARY KEY AUTO_INCREMENT,
    # NOT NULL非空约束，一个表中可以有多个
    name VARCHAR(200) NOT NULL,
    price FLOAT NOT NULL,
    # DEFAULT默认约束，可以提前设置默认值，一个表中可以有多个
    is_self VARCHAR(200) DEFAULT '自营',
    # UNIQUE唯一约束，值唯一，一个表中可以有多个
    category_id INT UNIQUE,
    score FLOAT
);
DESC dress;
TRUNCATE dress;
# 删除之前先插入十条数据，第一个主键自增可以不用管
INSERT INTO dress (name, price, is_self, category_id, score) VALUES
                    ('A', 32.33, '自营', 2, 1.3),
                    ('B', 52.33, '自营', 1, 3.4),
                    ('C', 36.33, '非自营', 3, 4.3),
                    ('D', 34.33, '自营', 4, 4.5),
                    ('E', 132.43, '非自营', 6, 2.1),
                    ('F', 32.34, '自营', 7, NULL),
                    ('G', 92.35, '非自营', 5, 4.9),
                    ('H', 12.33, '自营', 9, 5.0),
                    ('I', 72.42, '非自营', 8, 4.1),
                    ('J', 89.42, '非自营', 10, 4.6);
# 删除所有数据
DELETE FROM dress;
INSERT INTO dress (name, price, is_self, category_id, score) VALUES
                    ('KKKK', 32.33, '自营', 111, 1.3);
TRUNCATE dress;
INSERT INTO dress (name, price, is_self, category_id, score) VALUES
                    ('ssss', 32.33, '不自营', 888, 1.3);
#按照下列要求完成DML操作：
#使用数据库db_hw2
USE db_hw2;
#在该库中创建一个student表，字段有编号、学号、姓名、语文成绩、英语成绩、数学成绩等；
#对于这些字段，要求：编号是整型且是主键并且是自动增长的，学号是字符串；
DROP TABLE student;
CREATE TABLE student(
    id INT PRIMARY KEY AUTO_INCREMENT,
    num VARCHAR(100),
    name VARCHAR(100),
    cgrade FLOAT,
    egrade FLOAT,
    mgrade FLOAT
);
# 给student表添加如下10条数据；
INSERT INTO student VALUES (2, '20210908002', '李进', 67, 53, 95),
                           (3, '20210908003', '王俊', 87, 78, 77),
                           (4, '20210908004', '李云云', 80, 98, 92),
                           (5, '20210908005', '谢来财', 82, 84, 67),
                           (6, '20210908006', '张进宝', 55, 85, 89),
                           (7, '20210908007', '黄蓉儿', 79, 86, 90),
                           (8, '20210908008', '刘小雪', 71, 90, 91),
                           (9, '20210908009', '夏金章', 89, 91, 96),
                           (10, '20210908010', '杨洋', 83, 65, 90);
# 修改id为4的这条数据的语文成绩为88，删除id为10的这条数据内容；
UPDATE student SET cgrade=88 WHERE id=4;
DELETE FROM student WHERE id=10;



#可以自己去任意购物网站上找对应商品
#任务1: 根据商品参数创建一张表,字段至少5个
CREATE TABLE computer(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    ranking INT,
    address VARCHAR(200),
    price FLOAT
);
#任务2: 插入同类型商品至少10条数据
INSERT INTO computer(name, ranking, address, price) VALUES
    ('新品17英寸酷睿i9笔记本电脑N5095商务办公追剧游戏上网本电脑',47,'广东广州',699.00),
    ('正品15.6寸酷睿i7笔记本电脑N5095轻薄学生办公设计游戏轻薄本',30,'广东广州',699.00),
    ('21.5寸安卓一体机厂家触控一体机平板电脑21.5寸电容触摸屏安卓机',36,'广东深圳',499.00),
    ('定制11.97寸智能安卓平板电脑 适用于医院病房智慧终端 源头工厂',71,'广东广州',680.00),
    ('16英寸酷睿i7/i9设计渲染性能游戏本RTX4060独显8G笔记本电脑批发',50,'广东深圳',1700.00),
    ('12代i9台式电脑主机12900KF/RTX4080/16G设计师渲染建模电脑整机',80,'广东深圳',3599.00),
    ('戴尔Dell Pro Plus小型电脑主机台式机Ultra5 235 Ultra7 265 16G',59,'广东广州',7799.00),
    ('全新12代N100迷你电脑主机4K双屏工控台式机微型家用办公mini pc',99,'广东广州',799.00),
    ('新品17英寸酷睿i9笔记本电脑N5095商务办公追剧游戏上网本电脑',47,'广东深圳',1699.00),
    ('新品17英寸酷睿i9笔记本电脑N5095商务办公追剧游戏上网本电脑',47,'广东广州',6699.00);
