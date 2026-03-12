INSERT ALL
  INTO snack VALUES (101, '새우깡', '농심', 90.0, 1500, TO_DATE('2026-12-01', 'YYYY-MM-DD'))
  INTO snack VALUES (102, '꼬깔콘', '롯데', 72.0, 1500, TO_DATE('2026-11-15', 'YYYY-MM-DD'))
  INTO snack VALUES (103, '포카칩', '오리온', 66.0, 1800, TO_DATE('2026-10-30', 'YYYY-MM-DD'))
  INTO snack VALUES (104, '오레오', '동서', 100.0, 2000, TO_DATE('2027-03-20', 'YYYY-MM-DD'))
  INTO snack VALUES (105, '빼빼로', '롯데', 54.0, 1200, TO_DATE('2026-09-09', 'YYYY-MM-DD'))
  INTO snack VALUES (106, '칙촉', '롯데', 120.0, 2500, TO_DATE('2026-08-31', 'YYYY-MM-DD'))
  INTO snack VALUES (107, '홈런볼', '해태', 46.0, 1000, TO_DATE('2026-07-25', 'YYYY-MM-DD'))
  INTO snack VALUES (108, '에이스', '해태', 112.0, 1800, TO_DATE('2027-01-10', 'YYYY-MM-DD'))
  INTO snack VALUES (109, '맛동산', '해태', 90.0, 1500, TO_DATE('2026-12-20', 'YYYY-MM-DD'))
  INTO snack VALUES (110, '초코파이', '오리온', 468.0, 4500, TO_DATE('2027-02-14', 'YYYY-MM-DD'))
  INTO snack VALUES (111, '죠리퐁', '크라운', 70.0, 1200, TO_DATE('2026-11-01', 'YYYY-MM-DD'))
  INTO snack VALUES (112, '버터링', '롯데', 86.0, 1500, TO_DATE('2026-10-15', 'YYYY-MM-DD'))
  INTO snack VALUES (113, '오징어집', '농심', 83.0, 1500, TO_DATE('2026-09-30', 'YYYY-MM-DD'))
  INTO snack VALUES (114, '감자깡', '농심', 90.0, 1500, TO_DATE('2026-08-20', 'YYYY-MM-DD'))
  INTO snack VALUES (115, '자갈치', '농심', 90.0, 1500, TO_DATE('2026-07-15', 'YYYY-MM-DD'))
  INTO snack VALUES (116, '고래밥', '오리온', 40.0, 800, TO_DATE('2026-06-30', 'YYYY-MM-DD'))
  INTO snack VALUES (117, '꼬북칩', '오리온', 55.0, 1800, TO_DATE('2027-04-01', 'YYYY-MM-DD'))
  INTO snack VALUES (118, '탕후루젤리', '크라운', 50.0, 1000, TO_DATE('2026-05-20', 'YYYY-MM-DD'))
  INTO snack VALUES (119, '야채크래커', '크라운', 140.0, 2000, TO_DATE('2027-01-31', 'YYYY-MM-DD'))
  INTO snack VALUES (120, '몽쉘', '롯데', 192.0, 3500, TO_DATE('2027-05-10', 'YYYY-MM-DD'))
SELECT * FROM DUAL;

insert into SNACK values (16, '홈런볼초코', '해태', 46.0, 1300, '2026-07-14');

COMMIT;

select * from SNACK;

-- 모든 과자의 이름, 제조사, 가격
select S_NAME, S_COM, S_PRICE from SNACK;

-- 필드명이 맘에 안들거나 볼때 바꾸고싶다면 xxx로 바꿔서 보여줄 수 있음(원본 테이블은 수정x)
select S_NAME, S_COM as s_corp, S_PRICE as s_cost from SNACK;

-- 이름, 가격
select S_NAME, S_PRICE from SNACK;

-- ex)부가세 처리
select S_NAME, S_PRICE, S_PRICE*0.2 as s_vat, S_PRICE*1.2 as finalcost from SNACK;

-- test

-- 전체 과자의 이름, 제조사, 가격, g당 단위가격(s_gram)
select S_NAME, S_COM, S_PRICE, round(S_PRICE/S_WEIGHT, 1) as s_gvalue from SNACK;

-- vat, gram 레코드(행)行 연산
-- 行列

-- 함수 avg, max, min, sum, count

-- 列 열 연산
-- 모든 과자들의 평균가격
select avg(S_PRICE) from SNACK;

-- 제일 싼 과자 가격
select min(S_PRICE) from SNACK;

-- 유통기한이 제일 긴 과자
select max(S_EXP) from SNACK;

-- 과자의 개수
select count(S_ID) from SNACK;  --중복을 신경쓰지않고 개수를 셈

-- 전체 과자의 이름, 가격, 회사
-- 과자의 이름이 양파링인가?
select S_NAME, S_PRICE, S_COM from SNACK where S_NAME = '버터링';

-- 롯데 과자들의 평균가격
select avg(S_PRICE) from SNACK where S_COM = '롯데';

-- 먹으면 안되는(유통기한이 지난 과자들의 이름,가격)
select S_NAME, S_PRICE from SNACK where S_EXP < '2026-12-01';

---------------------------------------------------------------
-- '%ㅋ' : ㅋ로 끝나는거
-- 'ㅋ%' : ㅋ로 시작하는거
-- '%ㅋ%' : ㅋ가 포함된거
---------------------------------------------------------------

select * from SNACK;
select S_NAME, S_PRICE from SNACK where S_NAME like '%깡';

-- 홈런볼 시리즈의 모든 메뉴
select S_NAME, S_COM, S_PRICE from SNACK where S_NAME like '홈런볼%';

-- 쉐이크(딸기맛), 쉐이크(초코맛), 딸기쉐이크, 초코쉐이크


-- Test 빼빼로 시리즈의 과자 이름 가격

insert into SNACK values (216, '누드빼빼로', '롯데', 100.0, 1200, sysdate);
insert into SNACK values (219, '아몬드빼빼로', '롯데', 100.0, 1200, sysdate);
insert into SNACK values (230, '빼빼로', '롯데', 100.0, 1200, sysdate);
insert into SNACK values (250, '빼빼로딸기', '롯데', 100.0, 1500, sysdate);

select S_NAME, S_PRICE from SNACK where S_NAME like '%빼빼로%';

-- 칩이 들어간 과자중 최고가격
select max(S_PRICE) from SNACK where S_NAME like '%칩';

-- 가장 비싼 과자의 정보
select * from SNACK where S_PRICE = (select max(S_PRICE) from SNACK);



-----------------------------------------------------------
-- subquery (query 속의 query)

-- 평균가보다 비싼 과자(이름, 가격)
select S_NAME, S_PRICE from SNACK where S_PRICE>(select avg(S_PRICE) from SNACK);

-- 제일 무거운 과자의 이름과 가격
select S_NAME, S_PRICE from SNACK where S_WEIGHT = (select max(S_WEIGHT) from snack);

-- 농심 과자의 평균가보다 비싼 과자의 전체정보
select * from SNACK where S_PRICE>(select avg(S_PRICE) from SNACK where S_COM = '농심');

-- 해태과자 중 제일 비싼 과자보다 싼 나머지 과자들의 전체정보
select * from SNACK where S_PRICE < (select max(S_PRICE) from SNACK where S_COM = '해태');

-----------------------------------------------------
-- 농심 해태 과자 정보 전체
select * from SNACK where S_COM = '해태'or S_COM = '농심';

-- 가격이 300~1000인 과자들의 전체정보
select * from SNACK where S_PRICE >= 300 and S_PRICE <= 1000;


-----------------------------------------------------------

-- 정렬    order by 컬럼    desc(역순, 내림차순),     asc(정방향, 오름차순)
select * from SNACK where S_COM = '해태' order by S_NAME desc ;

-- 과자 전체정보를 가격순으로 오름차순정리
select * from SNACK order by S_PRICE asc , S_NAME desc ;

-- 2000원이 전재산
-- 내가 사먹을 수 있는 과자 전체 리스트
-- 유통기한이 긴 순서대로
select * from SNACK where S_PRICE <= 2000 order by S_EXP desc;


----------------------------------------------------------
-- 자료형  10글자까지 가변
-- varchar2(10 char)

-- 불변
--  aaaaa (char 5) - 무조건 5글자


