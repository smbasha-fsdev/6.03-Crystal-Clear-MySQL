
-- =====================================================
-- PROJECT : CRYSTAL CLEAR MYSQL
-- FILE    : 002-INSERT-DATA.sql
-- PURPOSE : Insert original records into all three tables
-- DATABASE: MySQL 8.4
-- =====================================================


-- =====================================================
-- 1. INSERT DATA INTO DEPT
-- TOTAL RECORDS: 9
-- =====================================================

INSERT INTO DEPT (DEPT_ID, DEPT_NAME, MANAGER_ID, LOC_ID)
VALUES
(20, 'Admin', 300, 2100),
(21, 'Marketing', 301, 2200),
(22, 'Shipping', 302, 2300),
(23, 'IT', 303, 2400),
(24, 'Sales', 304, 2500),
(25, 'Executive', 305, 2600),
(110, 'Acc', 306, 2700),
(190, 'Contracting', NULL, 2800),
(26, 'Admin', 307, 2900);


-- =====================================================
-- 2. INSERT DATA INTO EMP
-- TOTAL RECORDS: 19
-- =====================================================

INSERT INTO EMP
(
    EMP_ID, F_NAME, L_NAME, EMAIL, PHONE_NUMBER,
    HIRE_DATE, JOB_ID, SALARY, COMMISSION_PCT,
    MANAGER_ID, DEPT_ID
)
VALUES
(1, 'Akash', 'Pandey', 'akash@gmail.com', '9997766',
 '2012-03-29', 'AD_PRES', 34000.00, NULL, NULL, 21),

(2, 'Prabhakaran', 'Ganeshan', 'pk@gmail.com', '77665522',
 '2012-05-25', 'AD_VP', 45000.00, NULL, 100, 22),

(3, 'DEEP', 'Nair', 'deep@gmail.com', '876297',
 '2012-04-19', 'AD_VP', 55000.00, 0.50, 101, 24),

(4, 'Ashwin', 'K', 'ash@gmail.com', '66554433',
 '2011-02-27', 'IT_PROG', 36000.00, 0.75, NULL, 110),

(5, 'John', 'Williams', 'sfda@gmail.com', '7456465',
 '2010-12-15', 'IT_PROG', 18000.00, 1.50, 110, 25),

(7, 'Shashi', 'Raj', 'Sac@gmail.com', '9575673',
 '2010-08-25', 'ST_MAN', 85000.00, 1.20, NULL, 22),

(8, 'Andy', 'J', 'And@gmail.com', '8579452',
 '2012-08-28', 'ST_CLERK', 28500.00, 0.90, NULL, 22),

(9, 'Daniel', 'King', 'sas@gmail.com', '5423424',
 '2010-06-24', 'ST_CLERK', 12000.00, 1.20, 117, 23),

(10, 'Adam', 'Sam', 'adam@gmail.com', '325674',
 '2007-04-16', 'ST_CLERK', 53000.00, 1.20, 196, 110),

(11, 'Meghana', 'Devraj', 'Meg@gmail.com', '3453424',
 '2008-10-25', 'ST_CLERK', 53000.00, 1.20, 165, 24),

(12, 'Madavan', 'Manish', 'mad@gmail.com', '4353213',
 '2008-12-30', 'SA_MAN', 25000.00, 0.30, 198, 23),

(13, 'Braven', 'Bhupathi', 'Brav@gmail.com', '12342231',
 '2008-09-27', 'SA_REP', 45500.00, 0.20, 114, 22),

(14, 'Mamatha', 'T', 'Mam@gmail.com', '53434334',
 '2010-07-25', 'SA_REP', 46000.00, 0.20, NULL, 23),

(15, 'Savitha', 'Singh', 'savi@gmail.com', '3443333',
 '2010-02-23', 'SA_REP', 12000.00, 0.15, NULL, 24),

(16, 'Mrudul', 'Kumar', 'mru@gmail.com', '322378445',
 '2010-04-30', 'AD_ASST', 19500.00, 1.20, NULL, 23),

(17, 'Pankaj', 'patel', 'pap@gmail.com', '322378445',
 '2010-04-23', 'MD_MAN', 39500.00, 1.20, NULL, 22),

(18, 'Janardhan', 'Tohn', 'Tohn@gmail.com', '322378445',
 '2011-05-28', 'MD_REP', 29500.00, 1.20, NULL, 22),

(19, 'Sardhar', 'L', 'Sar@gmail.com', '322378445',
 '2010-04-29', 'AC_MGR', 29500.00, 1.20, NULL, 110),

(20, 'Jinnath', 'Whala', 'jinn@gmail.com', '322378445',
 '2010-04-30', 'AC_ACCOUNT', 9500.00, 1.20, NULL, 110);


-- =====================================================
-- 3. INSERT DATA INTO J_GRADE
-- TOTAL RECORDS: 7
-- =====================================================

INSERT INTO J_GRADE (GRADE, LOW_SAL, HIGH_SAL)
VALUES
('A', 2000, 60000),
('B', 9001, 19000),
('D', 1001, 25000),
('F', 25001, 35000),
('H', 35001, 89000),
('I', 45001, 99000),
('J', 55001, 199000);


-- =====================================================
-- 4. VERIFY TOTAL RECORDS
-- =====================================================

SELECT COUNT(*) AS TOTAL_DEPARTMENTS FROM DEPT;

SELECT COUNT(*) AS TOTAL_EMPLOYEES FROM EMP;

SELECT COUNT(*) AS TOTAL_GRADES FROM J_GRADE;


-- =====================================================
-- END OF FILE
-- =====================================================
