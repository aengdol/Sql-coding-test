-- 문제: 대여 기록이 존재하는 자동차 리스트 구하기 (프로그래머스)
-- 조건: 세단 + 10월에 대여 시작한 기록이 있는 차, CAR_ID 내림차순
--
-- 고민한 점
-- 1) 처음엔 JOIN + DISTINCT로 풀었음
--    → "기록이 있는지"만 보면 되므로 EXISTS가 의도에 더 맞음
-- 2) MONTH(START_DATE) = 10 대신 범위 조건 사용
--    → 컬럼에 함수를 씌우지 않아야 인덱스를 탈 수 있음
-- 3) DISTINCT는 함수가 아니라 행 전체에 적용됨 (괄호 X)

SELECT c.CAR_ID
FROM CAR_RENTAL_COMPANY_CAR AS c
WHERE c.CAR_TYPE = '세단'
  AND EXISTS (
    SELECT 1
    FROM CAR_RENTAL_COMPANY_RENTAL_HISTORY AS h
    WHERE h.CAR_ID = c.CAR_ID
      AND h.START_DATE >= '2022-10-01'
      AND h.START_DATE <  '2022-11-01'
  )
ORDER BY c.CAR_ID DESC;
