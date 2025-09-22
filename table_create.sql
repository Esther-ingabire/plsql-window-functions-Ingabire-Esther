create table customers (
   customer_id number primary key,
   name        varchar2(100) not null,
   region      varchar2(50),
   email       varchar2(100),
   join_date   date default sysdate
);




create table products (
   product_id number primary key,
   name       varchar2(100) not null,
   category   varchar2(50),
   price      number(10,2) not null
);



create table transactions (
   transaction_id number primary key,
   customer_id    number
      references customers ( customer_id ),
   product_id     number
      references products ( product_id ),
   store_id       number not null,
   sale_date      date default sysdate,
   quantity       number not null,
   amount         number(10,2)  -- store amount explicitly or calculate in queries
);