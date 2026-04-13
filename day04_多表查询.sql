# 快捷键：大小写切换： ctrl+shift+U
# 创建表
CREATE DATABASE test_engine;
USE test_engine;
# 创建表
CREATE TABLE text_tb(
    id INT PRIMARY KEY AUTO_INCREMENT
);
CREATE TABLE text_tb1(
    id INT PRIMARY KEY AUTO_INCREMENT
);
CREATE TABLE text_tb11(
    id INT PRIMARY KEY AUTO_INCREMENT
);
SHOW CREATE TABLE text_tb11;

# 注意:如果要删除有外键约束的主从表,先删除从表,再删除主表
drop table if exists products1;
drop table if exists category1;
# 创建分类表
CREATE TABLE category1(
    cid   VARCHAR(32) PRIMARY KEY, # 分类id
    cname VARCHAR(100)             # 分类名称
);

# 商品表
CREATE TABLE products1(
    pid         VARCHAR(32) PRIMARY KEY,
    pname       VARCHAR(40),
    price       DOUBLE,
    category_id VARCHAR(32),
-- 建表时添加外键约束:   CcONSTRAINT [外键约束名] FOREIGN KEY (外键名) REFERENCES 主表名 (主表主键)
    CONSTRAINT FOREIGN KEY (category_id) REFERENCES category1 (cid)
);
ALTER TABLE products1 DROP FOREIGN KEY products1_ibfk_1;
-- 增加外键
ALTER TABLE products1 ADD CONSTRAINT wj FOREIGN KEY (category_id) REFERENCES category1(cid);

# 多表查询
# 避免使用笛卡尔积——脏数据太多了，且可能不符合连接要求（不要直接使用JOIN不加其他限制条件）
# JOIN 和 ON（多表关联条件）固定搭配  ON->WHERE->HAVING
# MYSQL不支持 FULL OUTER JOIN...ON...
CREATE DATABASE day03_db;
USE day03_db;
# 建测试表
CREATE TABLE products
(
    id          INT PRIMARY KEY AUTO_INCREMENT, -- 商品ID
    name        VARCHAR(24)    NOT NULL,        -- 商品名称
    price       DECIMAL(10, 2) NOT NULL,        -- 商品价格
    score       DECIMAL(5, 2),                  -- 商品评分，可以为空
    is_self     VARCHAR(8),                     -- 是否自营
    category_id INT                             -- 商品类别ID
);

CREATE TABLE category
(
    id   INT PRIMARY KEY AUTO_INCREMENT, -- 商品类别ID
    name VARCHAR(24) NOT NULL            -- 类别名称
);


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
       (12, '迪奥996', 330.00, 9.70, '非自营', 3),
       (13, '百草味紫皮腰果',9,NULL,NULL,NULL);
# 再插入一条数据，为了演示，平常不使用：自觉遵守表外键和表主键是对应的
INSERT INTO products VALUES (14, 'DAIUBIDAIB',78,NULL,NULL,5);
# 演示笛卡尔积（交叉连接），CROSS JOIN不要用
# 隐式
SELECT * FROM products, category;
# 显式
SELECT * FROM products JOIN category;
# 内连接，最公平的
# 只留两个表的交集
# 显式
SELECT * FROM products JOIN category ON products.category_id = category.id;
# 和上述一样，由于要用两个表，所以给表命个别名,命别名之后，只能用别名
SELECT category.*, products.* FROM products JOIN category ON products.category_id = category.id;
SELECT c.*, p.* FROM products p JOIN category c ON p.category_id = c.id;
# 隐式
SELECT * FROM products, category WHERE products.category_id = category.id;

# 外连接：需求里有某个表的数据都需要保留
# 左外连接
SELECT * FROM products p LEFT OUTER JOIN category c ON p.category_id=c.id;
# 右外连接
SELECT * FROM products p RIGHT OUTER JOIN category c ON p.category_id=c.id;
# 注意：union 是上下合并两个sql结果，要求列数和列类型保持一致
# 全外连接一、无意义，拼接一下
SELECT p.id,p.name FROM products p
         UNION
SELECT c.id,c.name FROM category c;
# 左外连接 + 右外连接 = 全外连接
# 一、去重
SELECT * FROM products p LEFT OUTER JOIN category c ON p.category_id=c.id
UNION    # DISTINCT可以省略
# 右外连接
SELECT * FROM products p RIGHT OUTER JOIN category c ON p.category_id=c.id;
# 一、不去重
SELECT * FROM products p LEFT OUTER JOIN category c ON p.category_id=c.id
UNION ALL    # DISTINCT可以省略
# 右外连接
SELECT * FROM products p RIGHT OUTER JOIN category c ON p.category_id=c.id;

# 笛卡尔积
SELECT * FROM products,category;
# 内连接
# 显式内连接
SELECT * FROM products JOIN category ON products.category_id = category.id;
# 和上述一样，由于要用两个表，所以给表命个别名,命别名之后，只能用别名
SELECT * FROM products p JOIN category c ON p.category_id = c.id;



# 外连接
# 显式内连接
SELECT * FROM products LEFT JOIN category ON products.category_id = category.id;
# 和上述一样，由于要用两个表，所以给表命个别名,命别名之后，只能用别名
SELECT * FROM products p JOIN category c ON p.category_id = c.id;



# 查询所有手机的平均价格
# 一、先合并大表，然后在大表中查
SELECT AVG(price) FROM (SELECT p.*,c.name AS cname
                        FROM products p
                            INNER JOIN category c
                            ON c.id = p.category_id) AS t
                  WHERE cname = '手机';
# 二、要查的话：简单来说：SELECT AVG(price) FROM products WHERE category_id=1，再找下id=1
SELECT AVG(price) FROM products WHERE category_id=(SELECT id FROM category WHERE category.name='手机');
# 查询所有手机的平均价格
SELECT AVG(price)
    FROM
        products p
    JOIN
        category c
    ON c.id = p.category_id
    WHERE c.name = '手机';


# 自连接必须起别名才能用
# 查询江苏省下一级所有的市区（自连接方式）
SELECT c.id, c.title, p.id, p.title FROM areas c JOIN areas p ON c.pid=p.id
WHERE p.title='江苏省';
# TODO:查询江苏省下一级所有的市区（子查询方式）
SELECT '江苏省', shi.title FROM areas shi WHERE shi.pid=(SELECT id FROM areas WHERE title='江苏省');
# 查询南京市下一级所有的区县
SELECT c.id, c.title, p.id, p.title FROM areas c JOIN areas p ON c.pid=p.id
WHERE p.title='南京市';
# 查询南京市下一级所有的区县
SELECT '南京市', qu.title FROM areas qu WHERE qu.pid=(SELECT id FROM areas WHERE title='南京市');
# 拓展，省市县展示到一起
SELECT p.title, c.title, q.title FROM areas c
    JOIN areas p ON c.pid=p.id
    JOIN areas q ON q.pid=c.id;

# 查询价格大于平均价格的商品信息
SELECT * FROM products WHERE price > AVG(price);  # 报错
SELECT * FROM products WHERE price > AVG(price);  # 报错
SELECT * FROM products WHERE price > (SELECT AVG(price) FROM products);

# 查询各个商品和平均价格的差值
SELECT
    *,
    (SELECT AVG(price) FROM products) AS 平均价格,
    price-(SELECT AVG(price) FROM products)
FROM products;






# 多表查询
create database db_hw3;
use db_hw3;
# 创建 USER 表
CREATE TABLE USER(
	id INT PRIMARY KEY AUTO_INCREMENT,	-- 用户id
	NAME VARCHAR(20),			-- 用户姓名
	age INT                                 -- 用户年龄
);
# 添加数据
INSERT INTO USER VALUES (1,'张三',23);
INSERT INTO USER VALUES (2,'李四',24);
INSERT INTO USER VALUES (3,'王五',25);
INSERT INTO USER VALUES (4,'赵六',26);

-- 订单表
CREATE TABLE orderlist(
	id INT PRIMARY KEY AUTO_INCREMENT,	-- 订单id
	number VARCHAR(30),			-- 订单编号
	uid INT,    -- 外键字段
	CONSTRAINT ou_fk1 FOREIGN KEY (uid) REFERENCES USER(id)
);
-- 添加数据
INSERT INTO orderlist VALUES (1,'hm001',1);
INSERT INTO orderlist VALUES (2,'hm002',1);
INSERT INTO orderlist VALUES (3,'hm003',2);
INSERT INTO orderlist VALUES (4,'hm004',2);
INSERT INTO orderlist VALUES (5,'hm005',3);
INSERT INTO orderlist VALUES (6,'hm006',3);
INSERT INTO orderlist VALUES (7,'hm007',NULL);

-- 商品分类表
CREATE TABLE category(
	id INT PRIMARY KEY AUTO_INCREMENT,  -- 商品分类id
	NAME VARCHAR(10)                    -- 商品分类名称
);
-- 添加数据
INSERT INTO category VALUES (1,'手机数码');
INSERT INTO category VALUES (2,'电脑办公');
INSERT INTO category VALUES (3,'烟酒茶糖');
INSERT INTO category VALUES (4,'鞋靴箱包');

-- 商品表
CREATE TABLE product(
	id INT PRIMARY KEY AUTO_INCREMENT,   -- 商品id
	NAME VARCHAR(30),                    -- 商品名称
	cid INT, -- 外键字段
	CONSTRAINT cp_fk1 FOREIGN KEY (cid) REFERENCES category(id)
);
-- 添加数据
INSERT INTO product VALUES (1,'华为手机',1);
INSERT INTO product VALUES (2,'小米手机',1);
INSERT INTO product VALUES (3,'联想电脑',2);
INSERT INTO product VALUES (4,'苹果电脑',2);
INSERT INTO product VALUES (5,'中华香烟',3);
INSERT INTO product VALUES (6,'玉溪香烟',3);
INSERT INTO product VALUES (7,'计生用品',NULL);


-- 中间表
CREATE TABLE us_pro(
	upid INT PRIMARY KEY AUTO_INCREMENT,  -- 中间表id
	uid INT, -- 外键字段。需要和用户表的主键产生关联
	pid INT, -- 外键字段。需要和商品表的主键产生关联
	CONSTRAINT up_fk1 FOREIGN KEY (uid) REFERENCES USER(id),
	CONSTRAINT up_fk2 FOREIGN KEY (pid) REFERENCES product(id)
);
TRUNCATE us_pro;
-- 添加数据
INSERT INTO us_pro VALUES (NULL,1,1);
INSERT INTO us_pro VALUES (NULL,1,2);
INSERT INTO us_pro VALUES (NULL,1,3);
INSERT INTO us_pro VALUES (NULL,1,4);
INSERT INTO us_pro VALUES (NULL,1,5);
INSERT INTO us_pro VALUES (NULL,1,6);
INSERT INTO us_pro VALUES (NULL,1,7);
INSERT INTO us_pro VALUES (NULL,2,1);
INSERT INTO us_pro VALUES (NULL,2,2);
INSERT INTO us_pro VALUES (NULL,2,3);
INSERT INTO us_pro VALUES (NULL,2,4);
INSERT INTO us_pro VALUES (NULL,2,5);
INSERT INTO us_pro VALUES (NULL,2,6);
INSERT INTO us_pro VALUES (NULL,2,7);
INSERT INTO us_pro VALUES (NULL,3,1);
INSERT INTO us_pro VALUES (NULL,3,2);
INSERT INTO us_pro VALUES (NULL,3,3);
INSERT INTO us_pro VALUES (NULL,3,4);
INSERT INTO us_pro VALUES (NULL,3,5);
INSERT INTO us_pro VALUES (NULL,3,6);
INSERT INTO us_pro VALUES (NULL,3,7);
INSERT INTO us_pro VALUES (NULL,4,1);
INSERT INTO us_pro VALUES (NULL,4,2);
INSERT INTO us_pro VALUES (NULL,4,3);
INSERT INTO us_pro VALUES (NULL,4,4);
INSERT INTO us_pro VALUES (NULL,4,5);
INSERT INTO us_pro VALUES (NULL,4,6);
INSERT INTO us_pro VALUES (NULL,4,7);

-- 1.查询用户的编号、姓名、年龄,订单编号,注意:查询有订单的用户
SELECT u.id 用户编号, u.name 用户姓名, u.age 用户年龄,o.number 订单编号 FROM USER u JOIN orderlist o ON u.id = o.uid;
-- 2.用户的编号、姓名、年龄,订单编号.注意: 查询所有的用户包括没有订单的
SELECT u.id 用户编号, u.name 用户姓名, u.age 用户年龄,o.number 订单编号 FROM user u LEFT JOIN orderlist o ON u.id = o.uid;
-- 3.查询所有的订单。用户的编号、姓名、年龄。订单编号
SELECT u.id 用户编号, u.name 用户姓名, u.age 用户年龄,o.number 订单编号 FROM orderlist o LEFT JOIN user u ON u.id = o.uid;
-- 4.查询用户年龄大于23岁的信息。显示用户的编号、姓名、年龄。订单编号
SELECT u.id 用户编号, u.name 用户姓名, u.age 用户年龄,o.number 订单编号 FROM user u JOIN orderlist o ON u.id = o.uid WHERE u.age>23;
-- 5.查询张三和李四用户的信息。显示用户的编号、姓名、年龄。订单编号
SELECT u.id 用户编号, u.name 用户姓名, u.age 用户年龄,o.number 订单编号 FROM user u JOIN orderlist o ON u.id = o.uid WHERE u.name IN('张三','李四');
-- 6.查询商品分类的编号、分类名称。分类下的商品名称
SELECT c.id 商品分类编号, c.name 商品分类名称, p.name 商品名称 FROM category c JOIN product p ON c.id = p.cid;
-- 7.查询所有的商品分类。商品分类的编号、分类名称。分类下的商品名称
SELECT c.id 商品分类编号, c.name 商品分类名称, p.name 商品名称 FROM category c LEFT JOIN product p ON c.id = p.cid;
-- 8.查询所有的商品信息。商品分类的编号、分类名称。分类下的商品名称
SELECT p.*,c.id 商品分类编号, c.name 商品分类名称, p.name 商品名称 FROM product p LEFT JOIN category c ON c.id = p.cid;
-- 9.查询所有的用户和该用户能查看的所有的商品。显示用户的编号、姓名、年龄。商品名称
SELECT u.id 用户编号, u.name 用户姓名, u.age 用户年龄, p.name 商品名称
FROM user u
        JOIN us_pro up ON u.id = up.uid
        JOIN product p ON p.id = up.pid;
-- 10.查询张三和李四这两个用户可以看到的商品。显示用户的编号、姓名、年龄。商品名称
SELECT u.id 用户编号, u.name 用户姓名, u.age 用户年龄, p.name 商品名称
FROM user u
        JOIN us_pro up ON u.id = up.uid
        JOIN product p ON p.id = up.pid
WHERE u.name IN('张三','李四');

# 实操2
create table dept(
	deptno int primary key,  -- 部门编号  主键：唯一，非空
	dname varchar(14), 		 -- 部门名称
	loc varchar(13)			 -- 部门地址
);

insert into dept values	(10,'accounting','new york');
insert into dept values (20,'research','dallas');
insert into dept values	(30,'sales','chicago');
insert into dept values	(40,'operations','boston');

-- 员工表
create table emp(
	empno int  primary key, 	-- 员工编号
	ename varchar(10), 			-- 员工姓名
	job varchar(9), 			-- 员工工作
	mgr int, 					-- 员工直属领导编号
	hiredate date, 				-- 入职时间
	sal double, 				-- 工资
	comm double, 				-- 奖金
	deptno int  				-- 所在部门
);
insert into emp values(7369,'smith','职员',7566,'1980-12-17',800,null,20);
insert into emp values(7499,'allen','销售员',7698,'1981-02-20',1600,300,30);
insert into emp values(7521,'ward','销售员',7698,'1981-02-22',1250,500,30);
insert into emp values(7566,'jones','经理',7839,'1981-04-02',2975,null,20);
insert into emp values(7654,'martin','销售员',7698,'1981-09-28',1250,1400,30);
insert into emp values(7698,'blake','经理',7839,'1981-05-01',2850,null,30);
insert into emp values(7782,'clark','经理',7839,'1981-06-09',2450,null,10);
insert into emp values(7788,'scott','职员',7566,'1987-07-03',3000,2000,20);
insert into emp values(7839,'king','董事长',null,'1981-11-17',5000,null,10);
insert into emp values(7844,'turners','销售员',7698,'1981-09-08',1500,50,30);
insert into emp values(7876,'adams','职员',7566,'1987-07-13',1100,null,20);
insert into emp values(7900,'james','职员',7698,'1981-12-03',1250,null,30);
insert into emp values(7902,'ford','销售员',7566,'1981-12-03',3000,null,20);
insert into emp values(7934,'miller','职员',7782,'1981-01-23',1300,null,10);

-- 工资等级表
create table salgrade(
	grade int,-- 等级
	losal double, -- 最低工资
	hisal double ); -- 最高工资

insert into salgrade values (1,500,1000);
insert into salgrade values (2,1001,1500);
insert into salgrade values (3,1501,2000);
insert into salgrade values (4,2001,3000);
insert into salgrade values (5,3001,9999);

-- 注意：员工如果没有特殊指明，指的就是所有人。
-- 1、返回部门号及其本部门的最低工资。
SELECT deptno, MIN(sal) FROM emp GROUP BY deptno;
-- 拓展找出部门名称
-- 2、计算出员工的年薪，并且以年薪降序排序。
select ename,sal*12+ifnull(comm,0) from emp order by sal*12+ifnull(comm,0) desc;
# 若 comm=NULL，则 sal*12 + emp.comm*12 = 固定值 + NULL = NULL，最终该员工的年薪会显示 NULL，排序也失去意义。
SELECT ename 员工,sal*12+emp.comm*12 年薪 FROM emp ORDER BY sal*12+emp.comm*12 DESC;
-- 3、返回所有员工各个job工作的最低工资。
SELECT job, MIN(sal) FROM emp GROUP BY job;
-- 4、查找和scott从事相同工作的员工信息
SELECT * FROM emp WHERE job=(SELECT job FROM emp WHERE ename='scott');
-- 5、工资水平多于james的员工信息。
SELECT * FROM emp WHERE sal>(SELECT sal FROM emp WHERE ename='james');
-- 6、返回工资大于平均工资的员工信息。
SELECT * FROM emp WHERE sal>(SELECT AVG(sal) FROM emp);
-- 7、返回销售部(sales)所有员工的姓名。
# 子查询
SELECT ename FROM emp WHERE deptno=(SELECT deptno FROM dept WHERE dname='sales');
# 多表查询
SELECT ename
FROM (SELECT e.*, d.dname FROM emp e JOIN dept d ON e.deptno = d.deptno) t
WHERE dname='sales';

-- 8、返回工资高于30部门所有员工工资水平的员工信息。
# 子查询
SELECT * FROM emp WHERE sal>(SELECT MAX(sal) FROM emp WHERE deptno=30);
#多表连接

-- 9、返回查找最高工资和最低工资的职员信息
SELECT * FROM emp e WHERE (e.sal=(SELECT MAX(sal) FROM emp WHERE job='职员') OR
                           e.sal=(SELECT MIN(sal) FROM emp WHERE job='职员') )
                      AND e.job='职员';
SELECT * FROM emp e WHERE e.sal IN ((SELECT MAX(sal) FROM emp WHERE job='职员'),
                           (SELECT MIN(sal) FROM emp WHERE job='职员') )
                      AND e.job='职员';
SELECT * FROM (
    SELECT e.*,
    MAX(sal) OVER(PARTITION BY job) max_sal,
    MIN(sal) OVER(PARTITION BY job) min_sal
    FROM emp e
    WHERE e.job='职员') t WHERE t.sal=t.max_sal OR t.sal=t.min_sal;
# 窗口函数
-- 10、返回拥有员工的部门名、部门号。
SELECT dname, deptno FROM dept WHERE deptno IN(SELECT e.deptno FROM emp e WHERE e.deptno IS NOT NULL);
SELECT DISTINCT d.dname, d.deptno FROM dept d JOIN emp e ON d.deptno = e.deptno;
SELECT d.dname, d.deptno FROM dept d JOIN emp e ON d.deptno = e.deptno GROUP BY d.dname, d.deptno;
-- 11、返回员工的姓名、所在部门名及其工资。
SELECT e.ename, d.deptno,e.sal FROM emp e JOIN dept d ON e.deptno = d.deptno;
-- 12、返回从事职员工作的员工姓名和所在部门名称。
SELECT e.ename, d.dname FROM emp e JOIN dept d ON e.deptno = d.deptno;
-- 13、返回部门号、部门名、部门所在位置及其每个部门的员工总数。
SELECT d.deptno, d.dname, d.loc, COUNT(e.deptno) FROM dept d LEFT JOIN emp e ON d.deptno = e.deptno GROUP BY d.deptno;
-- 14、返回所有员工(职员或者销售员)和所属经理的姓名。
SELECT e1.ename,e1.job, e2.ename,e2.job FROM
(SELECT * FROM emp WHERE job IN('职员','销售员')) e1,
(SELECT * FROM emp) e2
WHERE e1.mgr=e2.empno;
SELECT e1.ename,e1.job, e2.ename,e2.job FROM emp e1 JOIN emp e2 ON e1.mgr=e2.empno WHERE e1.job IN ('职员','销售员');
-- 15、查询所有员工姓名、职位、薪水、薪资等级
SELECT e.ename, e.job, e.sal,sg.grade FROM emp e, salgrade sg WHERE e.sal BETWEEN sg.losal AND sg.hisal;
SELECT e.ename, e.job, e.sal,sg.grade FROM emp e JOIN salgrade sg ON e.sal BETWEEN sg.losal AND sg.hisal;


USE mysql;
SELECT * FROM user;
CREATE USER `ning@localhost` IDENTIFIED BY 'root';
DROP USER `ning@localhost`;

# 创建用户 itcast, 只能够在当前主机 localhost 访问，密码123456;


# 创建用户 ningning，可以在任意主机访问该数据库，密码123456；


# 修改用户 ningning的访问密码为1234；


# 删除 itcast@localhost用户
# 实现查找平均价格及原价和平均价格的差额
# 子查询
USE day03_db;
SELECT
    *,
    (SELECT AVG(price) FROM products) AS 平均价格,
    price-(SELECT AVG(price) FROM products) AS 差额 FROM products;
# 窗口函数
SELECT
    *,
    AVG(price) OVER() 平均价格,
    price - AVG(price) OVER() 差额
FROM products;

# 需求：查询各个学生分数和同性别整体平均分的差值
# 使用窗口函数
SELECT
    *,
    AVG(score) OVER(PARTITION BY gender) 学生成绩 ,
    score - AVG(score) OVER( PARTITION BY gender)  成绩差值
FROM students;

# 需求：查询商品平均价格和同自营整体平均分的差值
SELECT
    *,
    AVG(price) OVER(PARTITION BY is_self) 平均价格,
    price-AVG(price) OVER(PARTITION BY is_self) 差价
FROM products;

# 排名函数，会产生序号
# 需求，从商品中查看自营、非自营的数据，并且各自按照升序排序
SELECT * FROM products ORDER BY is_self,price;
# 三个排名函数 RANK(),DENSE RANK(),ROW_NUMBER
# 按照is_self分组，找出每个分组内的评分最高的三个商品
SELECT
    *
FROM (SELECT
    *,
    rank() OVER (PARTITION BY is_self ORDER BY score) r
FROM products) t
WHERE r <= 3;

# 按照is_self分组，找出每个分组内的价格最低的商品
# 这里的 r 是对价格的升序排序，价格最低取前三
SELECT
    *
FROM (SELECT
          *,
          RANK() OVER (PARTITION BY is_self ORDER BY price) r
      FROM products) t
WHERE r<=3;

SELECT
          *,
          RANK() OVER (PARTITION BY is_self ORDER BY price) r
      FROM products;

SELECT current_time();