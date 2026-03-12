create table menu10(
    m_no number(3) primary key,
    m_name varchar2(20 char) not null,
    m_price number(6) not null,
    m_place number(3) not null,
    constraint menu_res
        foreign key (m_place) references restaurant10 (r_no) on delete cascade
);

create table restaurant10(
    r_no number(3) primary key,
    r_name varchar2(30 char) not null,
    r_place varchar2(20 char) not null
);

create table human10(
    h_no number(2) primary key,
    h_name varchar2(20 char) not null,
    h_birth date not null
);

create table owner10(
    o_no number(2) primary key,
    o_ceo number(2) not null ,
    o_restaurant number(3) not null,
    constraint o_c_r
        foreign key (o_ceo) references human10 (h_no) on delete cascade,
        foreign key (o_restaurant) references restaurant10 (r_no) on delete cascade
);

insert into restaurant10 values (10, 'res1', '종각');
insert into restaurant10 values (20, 'res20', '혜화');

insert into menu10 values (1, 'menu1', 1000, 20);
select * from restaurant10;
select * from menu10;

delete restaurant10 where r_no = 20;

insert into human10 values (50, '김', to_date('1998-06-02'));
insert into owner10 values (1, 50, 10);

select * from human10;
select * from owner10;