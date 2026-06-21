-- 3차원 벡터 테스트 테이블
-- CONNECT BY 이중곱으로 (a, b, a+b) 격자 벡터 16개 생성
DROP TABLE vec2 PURGE;

CREATE TABLE vec2 (
    id    NUMBER PRIMARY KEY,
    label VARCHAR2(20),
    v     VECTOR
);

INSERT INTO vec2
SELECT ROWNUM,
       'p' || a.c || '_' || b.c,
       TO_VECTOR(JSON_ARRAY(a.c, b.c, a.c + b.c))
FROM (SELECT LEVEL c FROM dual CONNECT BY LEVEL <= 4) a,
     (SELECT LEVEL c FROM dual CONNECT BY LEVEL <= 4) b;
COMMIT;
-- 16 rows created (p1_1 ~ p4_4)

SELECT count(*) AS 벡터수 FROM vec2;
-- 결과: 16
