-- 같은 질의 벡터 [2,2,4]에 대해 거리 함수별 값 비교
-- 코사인은 방향 유사도라 크기가 달라도 0에 가까울 수 있음
SELECT id, label,
       ROUND(COSINE_DISTANCE(v, '[2,2,4]'), 3) AS cosine,
       ROUND(L2_DISTANCE(v, '[2,2,4]'), 3)     AS euclidean,
       ROUND(L1_DISTANCE(v, '[2,2,4]'), 3)     AS manhattan
FROM vec2
ORDER BY id
FETCH FIRST 5 ROWS ONLY;

-- 결과:
--  ID LABEL   COSINE  EUCLIDEAN  MANHATTAN
--   1 p1_1         0      2.449          4
--   2 p1_2      .018      1.414          2
--   3 p1_3      .039      1.414          2
--   4 p1_4      .055      2.449          4
--   5 p2_1      .018      1.414          2
-- p1_1=(1,1,2)는 [2,2,4]와 방향이 같아 cosine=0이지만 유클리드로는 2.449
