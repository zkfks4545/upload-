select * from snack;

-- delete SNACK;

drop table SNACK;

-- 숫자 자동으로 올리기 : sequence (테이블 무관, 별도의 존재) - 테이블에 엮여서 사용
-- create sequence 시퀀스명;

create sequence snack_seq;
-- 시퀀스명.nextval.
insert into snack values (
    snack_seq.nextval, '오징어땅콩', '오리온', 70.3, 1500, to_date('2026~07~03'));



