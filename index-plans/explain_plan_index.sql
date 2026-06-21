-- 인덱스 유무에 따른 실행계획 변화 (HR 스키마 employees 기준)

-- 1) 인덱스 없이 날짜 조건 조회 → 풀 스캔
EXPLAIN PLAN FOR
SELECT * FROM employees WHERE hire_date = DATE '1986-06-26';

SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL, NULL, 'BASIC'));
-- | Id | Operation         | Name      |
-- |  0 | SELECT STATEMENT  |           |
-- |  1 |  TABLE ACCESS FULL| EMPLOYEES |   ← 전체 테이블 스캔

-- 2) hire_date에 인덱스 생성
CREATE INDEX idx_hire ON employees(hire_date);

EXPLAIN PLAN FOR
SELECT * FROM employees WHERE hire_date = DATE '1986-06-26';

SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY(NULL, NULL, 'BASIC'));
-- | Id | Operation                           | Name      |
-- |  0 | SELECT STATEMENT                    |           |
-- |  1 |  TABLE ACCESS BY INDEX ROWID BATCHED| EMPLOYEES |
-- |  2 |   INDEX RANGE SCAN                  | IDX_HIRE  |   ← B-tree 타고 접근

-- 핵심: 인덱스가 없으면 조건 조회도 전체 스캔.
-- 인덱스가 있으면 INDEX RANGE SCAN 후 ROWID로 필요한 행만 읽는다.
-- 기본키는 UNIQUE 인덱스가 자동 생성되므로 별도 생성 없이 빠르다.
