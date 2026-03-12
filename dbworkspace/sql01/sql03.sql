select * from STUDENT;


--과자를 저장
--각각의 테이블에 pk가 있어야함

-- 이름, 제조사, 중량, 가격, 유통기한
create table snack(
    s_id number(3) primary key ,
    s_name varchar2(20 char) not null,
    s_com varchar2(20 char) not null,
    s_weight number(4,1) not null,
    s_price number (5) not null,
    s_exp date not null
);

    -- DML (CRUD)

    -- insert (C rud)
insert into snack values (0, '감자깡', '오리온', 50.8, 1400, sysdate);
insert into snack values (1, '양파깡', '오리온', 50.8, 1400, sysdate+5);
insert into snack values (2, '양파깡', '오리온', 100.5, 2000, sysdate+365);
insert into snack values (6, '콘초', '해태', 70.3, 1500, to_date('07-03-2026', 'MM-DD-YYYY'));

insert into snack values (9, '나쵸', '해태', 70.3, 1200, to_date('2026-07-03'));
insert into snack values (10, '콘치', '해태', 70.3, 1200, to_date('2026/07/03'));
insert into snack values (11, '오징어땅콩', '오리온', 70.3, 1200, to_date('2026~07~03'));

select * from snack;
