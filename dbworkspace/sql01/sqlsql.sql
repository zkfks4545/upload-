create table db_test(
    d_no number(2) primary key,
    d_name varchar2(20 char) not null,
    d_age number(2) not null
);

create sequence db_test_seq;

insert into db_test values (db_test_seq.nextval, 'asdf', 21);

select * from db_test;


drop table db_test;

--학생테이블
--name age address
create table student_db(
    s_no number(2) primary key,
    s_name varchar2(10 char) not null,
    s_age number(3) not null,
    s_add varchar2(30 char) not null
);


create sequence student_db_seq;

--테스트 데이터 1~2개
insert into student_db values (student_db_seq.nextval, 'st1', 10, 'jongro');
insert into student_db values (student_db_seq.nextval, 'st2', 12, 'jongro');
insert into student_db values (student_db_seq.nextval, 'qwerty', 14, 'seoul');
insert into student_db values (student_db_seq.nextval, 'asd', 20, 'jeju');

-- 조회
select * from student_db;
select s_name from student_db where s_no = 9;

select * from student_db where s_name like '%s%';

update student_db set s_name = '??' where S_NAME = '??';