select * from tt;

--한글자당 한글은 3바이트 영어는1바이트--
--테이블생성--
create table test111
(
    name varchar2(10 char),
    age number(3)
);

--자료 생성
insert into test111 values ('asdf', 20);

--테이블 조회
select * from test111;

drop table test111;