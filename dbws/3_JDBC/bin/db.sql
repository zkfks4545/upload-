--학생테이블
--name age address
create table student_db(
	s_no number(2) primary key,
	s_name varchar2(10 char) not null, 
	s_age number(3) not null,
	s_add varchar2(30 char) not null,
	);


create sequence student_db_seq;

--테스트 데이터 1~2개
insert into student_db values (student_db_seq.nextval, 'st1', 10, 'jongro');
insert into student_db values (student_db_seq.nextval, 'st2', 12, 'jongro');

-- 조회