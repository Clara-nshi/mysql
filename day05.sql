# 查看函数的使用说明
HELP 'ifnull';
# 演示常见的函数
# TODO: CEIL向上取整
SELECT CEIL(3.14);
# TODO: FLOOR向下取整
SELECT FLOOR(3.14);

# TODO: CONCAT连接字符串
SELECT CONCAT('ningning ','is ','a ','beauty');
# TODO: REPLACE替换
SELECT replace('ningning is a beauty','ningning','rose');

# TODO:substring 截取字符串
# 第一个数字：从第几个开始截
# 第二个数字截取几个(可以省略)
SELECT SUBSTRING('IBDAWFVUY',5);
# 从后往前开始截取
SELECT SUBSTRING('IBDAWFVUY',-2);
# 获取年
# TODO:YEAR
SELECT SUBSTRING('2026-06-18',1,4);
SELECT YEAR('2026-06-18');
# 获取月
# TODO:MONTH
SELECT SUBSTRING('2026-06-18',6,2);
SELECT MONTH('2026-06-18');
# TODO:WEEK
SELECT WEEK('2026-06-18');
# 获取日
# TODO:DAY
SELECT SUBSTRING('2026-06-18',-2);
SELECT day('2026-06-18');
# TODO:一年中的第多少天
SELECT DAYOFYEAR('2026-06-18');
# 今天是周几
SELECT DAYOFWEEK(NOW())-1;
SELECT CURRENT_DATE();
SELECT CURRENT_TIMESTAMP();
SELECT CURRENT_TIME();
# 时间原点：1970年1月1日 0点0分0秒
-- 基础查询：计算指定纪念日到现在的天数
SELECT
    DATEDIFF(CURDATE(), '2002-12-2') AS days_since_anniversary,
    -- 加ABS确保结果为正数（如果纪念日在未来也能正确显示剩余天数）
    ABS(DATEDIFF(CURDATE(), '2026-03-12')) AS abs_days;

-- 到目前我为止我活了
SELECT
    -- 总秒数差（当前时间戳 - 纪念日时间戳）
    ABS(UNIX_TIMESTAMP(NOW()) - UNIX_TIMESTAMP('2002-12-02 21:22:22')) AS total_seconds,
    -- 天数（总秒数 ÷ 86400 取整）
    FLOOR(ABS(UNIX_TIMESTAMP(NOW()) - UNIX_TIMESTAMP('2002-12-02 21:22:22')) / 86400) AS days,
    -- 剩余秒数（总秒数 % 86400）
    MOD(ABS(UNIX_TIMESTAMP(NOW()) - UNIX_TIMESTAMP('2002-12-02 21:22:22')), 86400) AS seconds_remaining;
SELECT TIMESTAMPDIFF(YEAR, '2002-12-02', now());
SELECT TIMESTAMPDIFF(MONTH, '2002-12-02', now());
SELECT TIMESTAMPDIFF(MINUTE, '2002-12-02', now());
SELECT TIMESTAMPDIFF(SECOND, '2002-12-02', now());



# TODO:ROUND四舍五入，默认保留整数
SELECT ROUND('3.423');
SELECT ROUND('3.423',1);   # 保留一位小数
SELECT ROUND('3.923');
SELECT ROUND('3.923',2);   # 保留两位小数

SELECT
    '2002-12-02' AS birth_date,
    DATE_ADD('2002-12-02', INTERVAL 10000 DAY) AS after_10000_days;

-- 计算2002-01-01 到 2030-12-31 的总天数（包含首尾）
SELECT
    DATEDIFF('2030-04-19', '2002-12-02') AS total_days;

# 窗口函数：查询每一行数据时，使用指定的窗口函数对每行关联的一组数据进行处理
# 简单、快速、多功能性：求差值、求占比、求排名、求累计值
# OVER(): 设置每一行数据关联的一组数据范围

DROP DATABASE db1;
SHOW DATABASES;
USE db1;