/* =========================================================
   数据库课堂实训：S、C、SC 三张表 + 第88页查询练习
   ========================================================= */


/* ---------------------------------------------------------
   0. 如果之前存在这些表，先删除
   注意顺序：先删 SC，再删 S、C
   --------------------------------------------------------- */

DROP TABLE IF EXISTS SC;
DROP TABLE IF EXISTS S;
DROP TABLE IF EXISTS C;


/* ---------------------------------------------------------
   1. 创建学生表 S
   SNO = 学号
   SN  = 姓名
   SEX = 性别
   AGE = 年龄
   --------------------------------------------------------- */

CREATE TABLE S (
    SNO VARCHAR(10) PRIMARY KEY,
    SN  VARCHAR(20) NOT NULL,
    SEX VARCHAR(10),
    AGE INTEGER
);


/* ---------------------------------------------------------
   2. 创建课程表 C
   CNO = 课程号
   CN  = 课程名称
   CT  = 学分
   --------------------------------------------------------- */

CREATE TABLE C (
    CNO VARCHAR(10) PRIMARY KEY,
    CN  VARCHAR(50) NOT NULL,
    CT  DECIMAL(3,1)
);


/* ---------------------------------------------------------
   3. 创建选课表 SC
   SNO   = 学号
   CNO   = 课程号
   SCORE = 成绩
   --------------------------------------------------------- */

CREATE TABLE SC (
    SNO   VARCHAR(10),
    CNO   VARCHAR(10),
    SCORE DECIMAL(5,1),
    PRIMARY KEY (SNO, CNO)
);


/* =========================================================
   4. 插入学生数据
   ========================================================= */

INSERT INTO S (SNO, SN, SEX, AGE) VALUES
('S001', '刘明',   '男', 19),
('S002', '刘洋',   '女', 20),
('S003', '欧阳华', '男', 19),
('S004', '欧阳雪', '女', 21),
('S005', '王阳明', '男', 20),
('S006', '李阳',   '女', 18),
('S007', '吴浩',   '男', 20),
('S008', '张三',   '男', 22);



INSERT INTO C (CNO, CN, CT) VALUES
('C01', 'Database',   4.0),
('C02', 'DB_Design',  3.0),
('C03', 'Data_Structure', 4.0),
('C04', 'Mathematics', 5.0);


INSERT INTO SC (SNO, CNO, SCORE) VALUES
('S001', 'C01', 92),
('S001', 'C02', NULL),
('S002', 'C01', 86),
('S002', 'C03', NULL),
('S003', 'C01', 78),
('S003', 'C02', 88),
('S004', 'C03', 95),
('S005', 'C02', NULL);


SELECT * FROM S;

SELECT * FROM C;

SELECT * FROM SC;


SELECT SN, SNO, SEX
FROM S
WHERE SN LIKE '刘%';



SELECT SN
FROM S
WHERE SN LIKE '欧阳_';


SELECT SN, SNO
FROM S
WHERE SN LIKE '_阳%';


SELECT SN, SNO, SEX
FROM S
WHERE SN NOT LIKE '吴%';

SELECT CNO, CT
FROM C
WHERE CN LIKE 'DB!_Design' ESCAPE '!';


SELECT SNO, CNO
FROM SC
WHERE SCORE IS NULL;


SELECT SNO, CNO
FROM SC
WHERE SCORE IS NOT NULL;


SELECT *
FROM S
WHERE SEX = '男'
  AND AGE < 20;


SELECT *
FROM S
WHERE AGE < 19
   OR AGE > 20;


/* =========================================================
   实训结束
   ========================================================= */