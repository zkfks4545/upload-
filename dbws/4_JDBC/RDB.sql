--RDB
-- 테이블 간의 관계를 중심으로 뭔가 --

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



create sequence menu_seq;
create sequence restaurant_seq;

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
