# Oracle 23ai Playground

Oracle Database 23ai의 **벡터 검색**과 **인덱스 실행계획**을 SQL*Plus에서 직접 실행하며 정리한 실습 노트.
각 `.sql` 파일에 실행했던 쿼리와 실제 출력 결과를 주석으로 함께 기록했다.

## Vector Search ([vector-search/](vector-search/))

| 파일 | 내용 |
|---|---|
| `01_setup.sql` | `VECTOR` 컬럼 테이블 생성 + `CONNECT BY` 이중곱으로 3차원 격자 벡터 16개 생성 |
| `02_distance_functions.sql` | 같은 질의 벡터에 대한 COSINE / L2(유클리드) / L1(맨해튼) 거리 비교 — 방향 vs 크기 차이 관찰 |
| `03_knn_exact.sql` | `FETCH EXACT` — 전수 비교 KNN 검색 |
| `04_ann_hnsw.sql` | `CREATE VECTOR INDEX … NEIGHBOR GRAPH` (HNSW) + `FETCH APPROXIMATE` — ANN 근사 검색 |

### KNN vs ANN vs HNSW

| | 무엇 | 속도 | 정확도 | Oracle 구문 |
|---|---|---|---|---|
| **KNN** | 가장 가까운 K개 찾기 (문제 정의) | 느림 (전수, O(N)) | 정확 | `FETCH EXACT FIRST k ROWS ONLY` |
| **ANN** | KNN을 근사로 빠르게 (접근법) | 빠름 | 근사 | `FETCH APPROXIMATE FIRST k ROWS ONLY` |
| **HNSW** | ANN을 구현하는 계층적 그래프 알고리즘 | 매우 빠름 | 높음 (조절 가능) | `CREATE VECTOR INDEX … ORGANIZATION INMEMORY NEIGHBOR GRAPH` |

KNN은 "무엇을 찾나"(문제), ANN은 "어떻게 빠르게 찾나"(전략), HNSW는 그 전략의 구체적 알고리즘.
`WITH TARGET ACCURACY 95`처럼 목표 정확도를 지정해 속도-정확도를 트레이드오프할 수 있다.

## Index & Execution Plan ([index-plans/](index-plans/))

`EXPLAIN PLAN` + `DBMS_XPLAN.DISPLAY`로 인덱스 생성 전후의 실행계획 변화를 비교:
`TABLE ACCESS FULL` → `INDEX RANGE SCAN` + `TABLE ACCESS BY INDEX ROWID BATCHED`.

## 환경

- Oracle Database 23ai Free + SQL*Plus
- 인덱스 실습은 HR 샘플 스키마(employees) 사용
