
-- =====================================================
-- PROJECT : CRYSTAL CLEAR MYSQL
-- FILE    : 001-CREATE-TABLES.sql
-- PURPOSE : Create the EMP, DEPT and J_GRADE tables
-- DATABASE: MySQL 8.4
-- ENGINE  : InnoDB
-- =====================================================


-- =====================================================
-- 1. CREATE DEPT TABLE
-- =====================================================

CREATE TABLE DEPT
(
    DEPT_ID INT,
    DEPT_NAME VARCHAR(100) NOT NULL,
    MANAGER_ID INT,
    LOC_ID INT,
    CONSTRAINT DEPRT_ID_PK PRIMARY KEY (DEPT_ID)
) ENGINE = InnoDB;


-- =====================================================
-- 2. CREATE EMP TABLE
-- =====================================================

CREATE TABLE EMP
(
    EMP_ID INT,
    F_NAME VARCHAR(50) NOT NULL,
    L_NAME VARCHAR(50) NOT NULL,
    EMAIL VARCHAR(100),
    PHONE_NUMBER VARCHAR(10),
    HIRE_DATE DATE NOT NULL,
    JOB_ID VARCHAR(10) NOT NULL,
    SALARY DECIMAL(9,2),
    COMMISSION_PCT DECIMAL(4,2),
    MANAGER_ID INT,
    DEPT_ID INT,

    CONSTRAINT EMPL_EMP_ID_PK PRIMARY KEY (EMP_ID),

    CONSTRAINT EMP_DEPAT_FK FOREIGN KEY (DEPT_ID)
        REFERENCES DEPT(DEPT_ID)
) ENGINE = InnoDB;


-- =====================================================
-- 3. CREATE J_GRADE TABLE
-- =====================================================

CREATE TABLE J_GRADE
(
    GRADE VARCHAR(2),
    LOW_SAL INT,
    HIGH_SAL INT
) ENGINE = InnoDB;


-- =====================================================
-- END OF FILE
-- =====================================================
