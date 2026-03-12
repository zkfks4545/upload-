create table coffee_test(
	c_no number(2) primary key,
	c_name varchar2(30 char) not null,
	c_price number(5) not null,
	c_origin varchar2(20 char) not null,
);

create sequence coffee_test_sql;

insert into coffee_test values (coffee_test_seq.nextval, 'americano', 2000, '콜롬비아');
insert into coffee_test values (coffee_test_seq.nextval, 'cafelatte', 2500, '블루마운틴');
insert into coffee_test values (coffee_test_seq.nextval, 'americano', 2000, '콜롬비아');

select * from coffee_test;
