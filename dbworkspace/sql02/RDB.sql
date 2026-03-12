-- --------------------------------------------------------------------

create table menu(
                     m_no number(3) primary key,
                     m_name varchar2(20 char) not null,
                     m_price number(6) not null,
                     m_place number(3) not null
);

create table restaurant(
                           r_no number(3) primary key,
                           r_name varchar2(30 char) not null,
                           r_place varchar2(20 char) not null
);

create table human(
                      h_no number(2) primary key,
                      h_name varchar2(20 char) not null,
                      h_birth date not null
);

create table owner(
                      o_no number(2) primary key,
                      o_ceo varchar2(20 char) not null ,
                      o_restaurant number(3) not null
);

create sequence menu_seq increment by 1 start with 1;
create sequence restaurant_seq increment by 1 start with 1;
create sequence human_seq increment by 1 start with 1;
create sequence owner_seq increment by 1 start with 1;

drop table human;
drop sequence human_seq;

insert into menu
values (menu_seq.nextval, '돼지곱창', 10000, 1);
insert into menu
values (menu_seq.nextval, '소곱창', 15000, 1);
insert into menu
values (menu_seq.nextval, '야채곱창', 9000, 2);
insert into menu
values (menu_seq.nextval, '카페라떼', 6000, 3);
insert into menu
values (menu_seq.nextval, '아메리카노', 4000, 3);
insert into menu
values (menu_seq.nextval, '돌체라떼', 7000, 4);

insert into RESTAURANT
values (RESTAURANT_seq.nextval, '황소곱창', '종로');
insert into RESTAURANT
values (RESTAURANT_seq.nextval, '동대문곱창', '동대문');
insert into RESTAURANT
values (RESTAURANT_seq.nextval, '황소곱창', '동대문');
insert into RESTAURANT
values (RESTAURANT_seq.nextval, '스타벅스', '종로');
insert into RESTAURANT
values (RESTAURANT_seq.nextval, '스타벅스', '강남');
insert into RESTAURANT
values (500, '스타벅스', '광화문');

select * from menu;
select * from RESTAURANT;

-- 메뉴추가
-- 스벅 광화문점에 체리블로썸 추가
insert into menu values (menu_seq.nextval,
                         '체리블로썸', 2000, 500);
--딸기스무디 1000원 2번레스토랑에 추가
insert into menu values (menu_seq.nextval,
                         '딸기스무디', 1000, 2);
--딸기스무디 동대문 곱창에 잘못 넣은거 스벅 종로점역으로 변경
update menu set m_place = 4 where m_no = 8;
-- 체리블로썸 메뉴 삭제
delete menu where m_no = 7;

insert into HUMAN
values (human_seq.nextval, '김', to_date('1980-05-05', 'YYYY-MM-DD'));
insert into HUMAN
values (human_seq.nextval, '나', to_date('1985-06-05', 'YYYY-MM-DD'));
insert into HUMAN
values (human_seq.nextval, '박', to_date('1980-07-05', 'YYYY-MM-DD'));
insert into HUMAN
values (human_seq.nextval, '이', to_date('1985-08-05', 'YYYY-MM-DD'));
insert into HUMAN
values (20, '최', to_date('1985-08-05', 'YYYY-MM-DD'));

select * from human;

insert into owner
values (OWNER_seq.nextval, 1, 1);
insert into owner
values (OWNER_seq.nextval, 2, 2);
insert into owner
values (OWNER_seq.nextval, 3, 3);
insert into owner
values (OWNER_seq.nextval, 4, 4);
insert into owner
values (OWNER_seq.nextval, 20, 4);

select * from owner;
--
select r_name, r_place from restaurant order by r_name;
-- 가장 비싼 메뉴의 정보
select * from menu where m_price = (
    select max(m_price) from menu
);
-- 최연장자의 정보
select * from human where h_birth = (
    select min(h_birth) from human
);

select avg(m_price) from menu where m_name like '%곱창%';
-- 종로에 있는 가게 정보
select * from restaurant where r_place = '종로';
select * from restaurant where r_place like '%종로%';
-- 가장 저렴한 메뉴를 파는 식당의 이름과 위치
select r_name, r_place from restaurant where r_no = (
    select m_place from menu where m_price =(
        select min(m_price) from menu
    )
);
-- 동대문에서 먹을수있는 음식의 이름과 가격
select m_name, m_price from menu where m_place in (
    select r_no from restaurant where r_place like '%동대문%'
);
-- Test
-- 곱창은 어느지역에 가면 먹을 수 있나?
select r_place from restaurant where r_no in (
    select m_place from menu where m_name like '%곱창%'
);
-- 제일 싼 커피..가 아니라 메뉴 를 파는 매장의 이름과 지역
select r_name, r_place from restaurant where r_no in (
    select m_place from menu where m_price = (
        select min(m_price) from menu
    )
);
-- 제일 싼 커피로 찾으려할 경우 설계오류로 제대로된 해결이 되지않음
-- 카테고리 컬럼
-- m-type : 1 : 음식 /2 : 음료 /3 : 커피

-----------------------------------------------------------------

-- join
-- 서로 다른 테이블을 연결 [관계를 명시할것]

-- 메뉴이름 가격 레스토랑이름 장소
select m_name, m_price, r_name, r_place from menu, restaurant where m_place = r_no;

-- 스타벅스 종로지점의 메뉴이름과 가격, 레스토랑정보
select m_name, m_price, r_no, r_name, r_place from menu, restaurant
where r_name = '스타벅스' and r_place like  '%종로%' and m_place = r_no;
-- 별칭을 부여하여 메서드처럼 쓸 수 있다.
select m_name, m_price, r.* from menu m, restaurant r
where r_name = '스타벅스' and r_place like  '%종로%' and m_place = r_no;

select m_name, m_price, r_no, r_name, r_place from menu, restaurant
where r_no = m_place and m_place = (
    select r_no from restaurant where r_name = '스타벅스' and r_place = '종로'
);

-- 제일 젊은 사장님네 가게의 매장명, 위치, 사장님 이름, 생일, 메뉴명, 가격
select r_name, r_place, h_name, h_birth, m_name, m_price from restaurant, human, menu, owner
where r_no = m_place and MOD(h_no,10) = o_ceo and o_restaurant = r_no and h_birth = (
    select max(h_birth) from human
);

select * from owner;
select * from human;
select * from menu;
select * from restaurant;

-- 최 연장자 아저씨네 메뉴명과 가격
select m_name, m_price from menu, restaurant, human, owner
where r_no = m_place and MOD(h_no,10) = o_ceo and o_restaurant = r_no and h_birth = (select min(h_birth) from human);
-- 안좋은방법
select m_name, m_price from menu where m_place = (
    select MOD(h_no,10) from human where h_birth = (
        select min(h_birth) from human
        )
    );

-- 황소곱창 가게의 전체 메뉴명 가격 매장위치
select m_name, m_price, r_place from menu, restaurant where r_no = m_place and r_name = '황소곱창';
-- 제일 싼 메뉴를 파는 매장명 위치 메뉴명 가격
select r_name, r_place, m_name, m_price from restaurant, menu where r_no = m_place and m_price = (
    select min(m_price) from menu
    );
-- 돼지곱창 가격 인상
update menu set m_price = 13000 where m_name = '돼지곱창';
-- 제일 싼 메뉴 무료이벤트
update menu set m_price = 0 where m_price = (select min(m_price) from menu);
-- 메뉴 전체의 평균가보다 비싼 메뉴를 10% 할인
update menu set m_price = m_price * 0.9 where m_price > (select avg(m_price) from menu);
-- 동대문지역 메뉴 일괄 1000원 인상
update menu set m_price = m_price + 1000 where m_place in (
    select r_no from restaurant where r_place = '동대문'
    );
-- 커피 중 라떼 메뉴 일괄 500원 인상
update menu set m_price = m_price + 500 where m_name like '%라떼%';
-- 라떼 메뉴 다 삭제
delete menu where m_name like '%라떼%';
-- 강남 스벅 메뉴 다 삭제
delete menu where m_place = (
    select r_no from restaurant where r_no = 5
    );
-- 강남 스벅 폐점
delete restaurant where r_no = 5;
-- 가게 이름에 곱창 들어간 매장의 메뉴 전부 삭제
delete menu where m_place in(select r_no from restaurant where r_name like '%곱창%');