-- KNN (정확 검색): 모든 벡터와 거리를 전수 계산 — FETCH EXACT
SELECT id, label,
       ROUND(VECTOR_DISTANCE(v, '[2,2,4]', EUCLIDEAN), 3) AS dist
FROM vec2
ORDER BY VECTOR_DISTANCE(v, '[2,2,4]', EUCLIDEAN)
FETCH EXACT FIRST 3 ROWS ONLY;

-- 결과:
--  ID LABEL    DIST
--   6 p2_2        0      ← (2,2,4) 자기 자신
--   2 p1_2    1.414
--   3 p1_3    1.414
