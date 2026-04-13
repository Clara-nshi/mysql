CREATE DATABASE hh1;
USE hh1;
CREATE TABLE student1(
    num  INT,
    name VARCHAR(100),
    age  INT
);
CREATE TABLE wangzhe(
    id INT,
    hero VARCHAR(100),
    line VARCHAR(100)
);
SHOW TABLES;
# 查看表的结构
DESC wangzhe;
# 修改指定表的名称
RENAME TABLE wangzhe TO wangzhe1;
SHOW TABLES;
# 删除表，可以删除多个
SHOW TABLES;
# 创建一个 users 数据表
CREATE TABLE users(
    id INT,
    name VARCHAR(100),
    address VARCHAR(300)
);
# 查看当前数据库中有哪些表
SHOW TABLES;
# 查看 users 数据表的结构
DESC users;
# 将users表重命名为user
RENAME TABLE users TO user;
# 显示表
SHOW TABLES;

# 3. 列的增删改查
# 前提创建表
CREATE TABLE product(
    id INT,
    name VARCHAR(100),
    price FLOAT
);
# ① 添加字段
ALTER TABLE product ADD description VARCHAR(100);
SHOW TABLES;
# ② 修改字段名及类型
ALTER TABLE product CHANGE description des VARCHAR(200);
DESC product;
# ③ 删除字段
ALTER TABLE product DROP price;
# 注意所有开发语言中，名字不要用关键字及中文，但是sql中如果想用关键字，可以添加反引号
DESC product;

#
# ① 添加字段
ALTER TABLE product ADD `desc` VARCHAR(100);
SHOW TABLES;
# ② 修改字段名及类型
ALTER TABLE product CHANGE `desc` ms VARCHAR(200);
DESC product;
# ③ 删除字段
ALTER TABLE product DROP price;
# 注意所有开发语言中，名字不要用关键字及中文，但是sql中如果想用关键字，可以添加反引号
DESC product;


CREATE TABLE nn(
    id INT,
    name VARCHAR(100),
    age INT
);
DESC nn;
ALTER TABLE nn ADD des VARCHAR(200);
DESC nn;
ALTER TABLE nn CHANGE des des1 VARCHAR(100);
DESC nn;
ALTER TABLE nn DROP des1;
DESC nn;

# 利用mysql存储班级学生信息
# 创建数据库
# 创建数据表
CREATE DATABASE school;
# 使用数据库
USE school;
# 创建表
CREATE TABLE class(
    id INT,
    name VARCHAR(100),
    gender VARCHAR(10)
);
DESC class;
# 输入学生数据
INSERT INTO class (id) VALUES (1);
DESC class;
INSERT INTO class (id, name) VALUES (2, 'mike');
DESC class;
INSERT INTO class (id, name, gender) VALUES (3, 'jenna', '女');
# 可以一次性插入多条数据
INSERT INTO class (id, name, gender) VALUES (3, 'jenna', '女'),(4, 'cuda','女');
# 没有指定字段，代表所有字段
INSERT INTO class VALUES (5, 'lili', '女'),(6, 'tim','男');




# 新建一个学校数据库，后缀可以加上数据库缩写
CREATE DATABASE school_db;
SHOW DATABASES;
# 新建一个表的数据，后缀可以加上tb
CREATE TABLE student_tb(
    id INT,
    name VARCHAR(10),
    gender VARCHAR(10)
);
SHOW TABLES;
DESC student_tb;
# 可以在表中插入数据了
# 字段和值一一对应
INSERT INTO student_tb (id) VALUES (1);
INSERT INTO student_tb (id, name) VALUES (1, 'mike');
# 这里有三个字段，当插入3个字段值时，字段名可以省略不写
INSERT INTO student_tb (id, name, gender) VALUES (2, 'Lily', 'girl');
# 功能如上
INSERT INTO student_tb VALUES (3, 'Tina', 'girl');

# 同样的也可以插入多条数据
INSERT INTO student_tb (id, name, gender) VALUES (4, 'Kate', 'girl'),(5,'Jane','girl');
INSERT INTO student_tb VALUES (6, 'Tim', 'boy'),(7,'K=Job','boy');

# 修改学生数据
UPDATE student_tb SET name = 'Lily';    #不推荐
UPDATE student_tb SET name = 'Lilyyyyy' WHERE id=1;

# 删除学生数据
#DELETE FROM student_tb;     #不推荐，数据删除不干净
DELETE FROM student_tb WHERE id=1;
# 如果非要删除所有的学生数据
# 可以使用truncate,这样删的比较干净
TRUNCATE TABLE student_tb;







# 修改学生数据
UPDATE class set gender='女';    # 不推荐
UPDATE class set name='wangwu' WHERE id = 1;

# 删除学生数据
DELETE FROM class; #慎用，数据全部删除，但是清理的不干净
TRUNCATE TABLE class;     # 专门做清空数据，清理的干净
DELETE FROM class WHERE id = 1;
DELETE FROM class WHERE name='jenna';




# 约束详解，主键约束primary key
CREATE TABLE grade_tb(
    id INT PRIMARY KEY,
    name VARCHAR(10),
    score FLOAT
);
DESC grade_tb;
# 演示主键约束的特点：修饰的那一列，值非空且唯一。
INSERT INTO grade_tb(id,name, score) VALUES (1,'张三',99);
INSERT INTO grade_tb(id,name, score) VALUES (2,' ',88);
INSERT INTO grade_tb(id,name, score) VALUES (NULL,' ',88);

# 删除主键约束
ALTER TABLE grade_tb DROP PRIMARY KEY;
ALTER TABLE grade_tb ADD PRIMARY KEY(id);






# 约束详解，主键约束primary key auto_increment
CREATE TABLE grade_tb_auto1(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(10),
    score FLOAT
);
DESC grade_tb_auto1;
# 演示主键自增的特点：修饰的主键，值非空、唯一且可以自增。
# 注意：主键如果设置了自增，当插入数据的时候，不指定主键或主键为0或者null的时候，自动增加1
INSERT INTO grade_tb_auto1(id,name, score) VALUES (1,'张三',99);
INSERT INTO grade_tb_auto1(id,name, score) VALUES (1,'李四',59);     # 主键重复，正常报错
INSERT INTO grade_tb_auto1(id,name, score) VALUES (NULL,'李四',59);  # NULL 代表占位，自动加1
INSERT INTO grade_tb_auto1(id,name, score) VALUES (0,'王五',88);
INSERT INTO grade_tb_auto1(id,name, score) VALUES (NULL,' ',88);
INSERT INTO grade_tb_auto1(name, score) VALUES ('赵六',88);          # 所以在增加数据的时候，可以不设置主键，只增加其他信息


ALTER TABLE grade_tb_auto1 AUTO_INCREMENT=100;
INSERT INTO grade_tb_auto1(name, score) VALUES ('111',88);          # 所以在增加数据的时候，可以不设置主键，只增加其他信息

# 删除主键约束
ALTER TABLE grade_tb_auto1 DROP PRIMARY KEY;
## delete 和 truncate 的区别
## delete 删除所有数据的时候：主键自增序列不清零
## truncate 删除所有数据的时候：主键自增序列会被重置
DELETE FROM grade_tb_auto1;
INSERT INTO grade_tb_auto1(name, score) VALUES ('222',999);
TRUNCATE grade_tb_auto1;
INSERT INTO grade_tb_auto1(name, score) VALUES ('222',999);


CREATE DATABASE db3;
SHOW CREATE DATABASE db3;
CREATE TABLE db3.stb2(
    id INT,
    name VARCHAR(100),
    gender VARCHAR(10),
    score float,
    `desc` VARCHAR(10)
);
SHOW CREATE TABLE db3.stb2;

# 数据类型和约束的作用，都是限制修饰的那一列数据
# 演示非空约束、唯一约束、默认约束
CREATE TABLE studens(
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) UNIQUE NOT NULL,
    gender VARCHAR(10) NOT NULL,
    score FLOAT NOT NULL,
    class VARCHAR(100) DEFAULT 'AI8班',
    bd date
);
# 查看表
DESC studens;
# 插入数据
INSERT INTO studens VALUES(0,'mike', '男','99','AI','2026-3-7');
INSERT INTO studens VALUES(0,'lisi', '男','99','AI','2026-3-7');
INSERT INTO studens VALUES(0,'lisi', '男','99','AI','2026-3-7');
INSERT INTO studens(name, gender, score, bd) VALUES('lisi1', '男','99','2026-3-7');   # 字段中不出现class，数据库中会出现默认值


# 创建数据库名db_student1
CREATE DATABASE db_student1;
SHOW DATABASES;
# 创建数据库名db_hw1
CREATE DATABASE db_hw1;
SHOW DATABASES;
# 切换数据库为db_student1
USE db_student1;
# 查看当前使用的哪个数据库
SELECT DATABASE();
# 查看所有数据库
SHOW DATABASES;
# 删除数据库db_student1
DROP DATABASE db_student1;
SHOW DATABASES;
# 查看当前使用的哪个数据库
SELECT DATABASE();     # 结果为null
# 切换数据库到db_hw1
USE db_hw1;
SELECT DATABASE();
# 在数据库db_hw1中创建一个数据student表，有用户sid、姓名name、性别sex、生日birthday；
CREATE TABLE student(
    sid INT,
    name VARCHAR(10),
    sex VARCHAR(10),
    birthday datetime
);
# 查看数据表中的字段信息
DESC student;
# 查看创建数据表语句；
SHOW CREATE TABLE student;
#再次创建一个数据little_student表,只有name一个字段
CREATE TABLE little_student(
    name VARCHAR(10)
);
# 查看所有表
SHOW TABLES;
# 删除little_student表
DROP TABLE little_student;
SHOW TABLES;
# 修改student数据表名为tb_student。
RENAME TABLE student TO td_student;
# 再次查看所有表
SHOW TABLES;

#创建数据库db_hw2
CREATE DATABASE db_hw2;
#在数据库db_hw2中创建一个数据tb_student表，有用户sid、姓名name、性别sex、生日birthday；注意如果表存在就使用已存在的哦!
USE db_hw2;
CREATE TABLE IF NOT EXISTS tb_student(
    sid INT,
    name VARCHAR(10),
    sex VARCHAR(10),
    birthday datetime
);
SHOW TABLES;
#添加一个字段名称为age 类型为int添加一个字段
ALTER TABLE tb_student ADD (age INT);
DESC tb_student;
#添加一个字段名称为desc 类型为varchar(200)
ALTER TABLE tb_student ADD (`desc` VARCHAR(200));
#查看所有字段信息
DESC tb_student;
#修改birthday字段,名称为birth  类型为datetime,修改完后再次查看字段信息查看是否变化
ALTER TABLE tb_student CHANGE birthday birth datetime;
DESC tb_student;
#删除desc字段,删除完后再次查看字段信息查看是否变化
ALTER TABLE tb_student DROP `desc`;
DESC tb_student;
#











