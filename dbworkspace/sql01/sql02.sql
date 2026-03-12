--주석

--실행단축키 ctrl + enter(커서 위치 실행 문장에)

--row, 행, record, 데이터 1개, data obj 라고 함
--column, 열, field, 속성

---------------------------------------------
--DBA : 서버 전원관리, 백업/복구, 계정관리,
--DBP : CRUD (Create, Read, Update, Delete) <= 목표
--DBU : db 사용 user
---------------------------------------------
--SQL : db 전용 언어
--DDL, DML, DCL
---------------------------------------------
--1)테이블 생성
--학생    이름, 나이, 국/영/일 점수

create table student(
    s_name varchar2(20 char),
    s_age number(2),
    s_kor number(3),
    s_en number(3),
    s_jp number(3)
);

--2)조회
select * from student;
--3)데이터 삽입/추가/생성 (Create)
insert into student values ('alpha', 20, 90, 80, 75);

insert into student (s_name, s_en) values ('beta', 60);

insert into student (s_kor, s_age, s_en, s_jp, s_name) values (70, 19, 45, 85, 'ceta');

--null 안쓴거
--필드 순서를 왜 바꾸는가?
    -- 0점 null 계산x 5항목 필수기입
--테이블에 옵션

create table student2(
                        s_name varchar2(20 char) primary key,
                        s_age number(2) not null,
                        s_kor number(3) not null,
                        s_en number(3) not null,
                        s_jp number(3) not null
);

insert into student2 values ('alpha', 20, 90, 95, 50);
insert into student2 (s_name, s_age, s_kor, s_jp) values ('beta', 19, 75, 95);
select * from student2;

-- not null : null 금지
-- primary key (pk) : not null + 테이블 내 중복 금지(고유 키)
-- 해당 테이블을 대표하는 값 => 테이블 각각에는 pk가 있는게 좋음
-- pk -> id

-- 데이터 수정 (Update)
-- 수정/변경/업뎃

-- st1 tbl 에서 국어점수 수정/변경
select * from student;

update student set S_AGE = S_AGE+1;

update student set s_jp = 65 where s_name = 'beta';

--데이터 삭제 (Delete)
--st1 tbl ceta del

delete student where s_name = 'ceta';
