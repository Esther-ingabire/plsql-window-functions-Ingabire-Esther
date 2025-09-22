insert into customers (
   customer_id,
   name,
   region,
   email,
   join_date
) values ( 1001,
           'John Doe',
           'Kigali',
           'john@email.com',
           to_date('2025-01-15','YYYY-MM-DD') );

insert into customers (
   customer_id,
   name,
   region,
   email,
   join_date
) values ( 1002,
           'Alice King',
           'Huye',
           'alice@email.com',
           to_date('2025-02-01','YYYY-MM-DD') );

insert into customers (
   customer_id,
   name,
   region,
   email,
   join_date
) values ( 1003,
           'Bob Smith',
           'Kigali',
           'bob@email.com',
           to_date('2025-01-20','YYYY-MM-DD') );


create table products (
   product_id number primary key,
   name       varchar2(100) not null,
   category   varchar2(50),
   price      number(10,2) not null
);




insert into products (
   product_id,
   name,
   category,
   price
) values ( 2001,
           'Coffee Beans',
           'Beverage',
           3500 );

insert into products (
   product_id,
   name,
   category,
   price
) values ( 2002,
           'Latte',
           'Beverage',
           4500 );

insert into products (
   product_id,
   name,
   category,
   price
) values ( 2003,
           'Blueberry Muffin',
           'Pastry',
           2500 );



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



insert into transactions (
   transaction_id,
   customer_id,
   product_id,
   store_id,
   sale_date,
   quantity,
   amount
) values ( 3001,
           1001,
           2001,
           101,
           to_date('2025-01-15','YYYY-MM-DD'),
           2,
           2 * 3500 );



insert into transactions (
   transaction_id,
   customer_id,
   product_id,
   store_id,
   sale_date,
   quantity,
   amount
) values ( 3002,
           1002,
           2002,
           102,
           to_date('2025-01-20','YYYY-MM-DD'),
           1,
           1 * 4500 );





insert into transactions (
   transaction_id,
   customer_id,
   product_id,
   store_id,
   sale_date,
   quantity,
   amount
) values ( 3003,
           1003,
           2003,
           101,
           to_date('2025-01-25','YYYY-MM-DD'),
           3,
           3 * 2500 );



insert into transactions (
   transaction_id,
   customer_id,
   product_id,
   store_id,
   sale_date,
   quantity,
   amount
) values ( 3004,
           1001,
           2002,
           101,
           to_date('2025-02-10','YYYY-MM-DD'),
           1,
           1 * 4500 );




insert into transactions (
   transaction_id,
   customer_id,
   product_id,
   store_id,
   sale_date,
   quantity,
   amount
) values ( 3005,
           1002,
           2001,
           102,
           to_date('2025-02-15','YYYY-MM-DD'),
           2,
           2 * 3500 );




select *
  from customers;


select *
  from products;


select *
  from transactions;


insert into customers (
   customer_id,
   name,
   region,
   email,
   join_date
) values ( 1004,
           'Carol White',
           'Kigali',
           'carol@email.com',
           to_date('2025-02-05','YYYY-MM-DD') );


insert into customers (
   customer_id,
   name,
   region,
   email,
   join_date
) values ( 1005,
           'David Brown',
           'Huye',
           'david@email.com',
           to_date('2025-02-10','YYYY-MM-DD') );


insert into customers (
   customer_id,
   name,
   region,
   email,
   join_date
) values ( 1006,
           'Eva Green',
           'Butare',
           'eva@email.com',
           to_date('2025-01-25','YYYY-MM-DD') );



insert into products (
   product_id,
   name,
   category,
   price
) values ( 2004,
           'Cappuccino',
           'Beverage',
           4000 );


insert into products (
   product_id,
   name,
   category,
   price
) values ( 2005,
           'Chocolate Cake',
           'Pastry',
           3000 );


insert into products (
   product_id,
   name,
   category,
   price
) values ( 2006,
           'Espresso',
           'Beverage',
           3500 );



insert into transactions (
   transaction_id,
   customer_id,
   product_id,
   store_id,
   sale_date,
   quantity,
   amount
) values ( 3006,
           1004,
           2004,
           101,
           to_date('2025-01-18','YYYY-MM-DD'),
           2,
           8000 );


insert into transactions (
   transaction_id,
   customer_id,
   product_id,
   store_id,
   sale_date,
   quantity,
   amount
) values ( 3007,
           1005,
           2005,
           102,
           to_date('2025-02-12','YYYY-MM-DD'),
           1,
           3000 );



insert into transactions (
   transaction_id,
   customer_id,
   product_id,
   store_id,
   sale_date,
   quantity,
   amount
) values ( 3008,
           1006,
           2006,
           103,
           to_date('2025-03-05','YYYY-MM-DD'),
           3,
           10500 );



insert into transactions (
   transaction_id,
   customer_id,
   product_id,
   store_id,
   sale_date,
   quantity,
   amount
) values ( 3009,
           1001,
           2003,
           101,
           to_date('2025-03-15','YYYY-MM-DD'),
           2,
           5000 );


insert into transactions (
   transaction_id,
   customer_id,
   product_id,
   store_id,
   sale_date,
   quantity,
   amount
) values ( 3010,
           1002,
           2006,
           102,
           to_date('2025-03-20','YYYY-MM-DD'),
           1,
           3500 );



-- Ranking: Top 5 customers by total revenue
select c.customer_id,
       c.name as customer_name,
       sum(t.amount) as total_revenue,
       row_number()
       over(
           order by sum(t.amount) desc
       ) as rn,       -- Unique sequential number
       rank()
       over(
           order by sum(t.amount) desc
       ) as rnk,            -- Same revenue gets same rank
       dense_rank()
       over(
           order by sum(t.amount) desc
       ) as dense_rnk, -- No gaps in rank
       percent_rank()
       over(
           order by sum(t.amount) desc
       ) as pct_rnk -- Relative rank between 0 and 1
  from transactions t
  join customers c
on t.customer_id = c.customer_id
 group by c.customer_id,
          c.name
 order by total_revenue desc;



-- Aggregate: Running monthly sales totals per store
select store_id,
       to_char(
          sale_date,
          'YYYY-MM'
       ) as month,
       sum(amount) as monthly_sales,
    -- Running total using ROWS
       sum(sum(amount))
       over(partition by store_id
            order by to_char(
              sale_date,
              'YYYY-MM'
           )
          rows between unbounded preceding and current row
       ) as running_total_rows,
    -- Running total using RANGE
       sum(sum(amount))
       over(partition by store_id
            order by to_char(
              sale_date,
              'YYYY-MM'
           )
          range between unbounded preceding and current row
       ) as running_total_range
  from transactions
 group by store_id,
          to_char(
             sale_date,
             'YYYY-MM'
          )
 order by store_id,
          month;





-- Navigation: Month-over-month growth per product
select p.product_id,
       p.name as product_name,
       to_char(
          sale_date,
          'YYYY-MM'
       ) as month,
       sum(t.amount) as monthly_sales,
       lag(sum(t.amount))
       over(partition by p.product_id
            order by to_char(
              sale_date,
              'YYYY-MM'
           )
       ) as prev_month_sales,  -- Previous month's sales
       round(
          (sum(t.amount) - lag(sum(t.amount))
                           over(partition by p.product_id
                                order by to_char(
                                  sale_date,
                                  'YYYY-MM'
                               )
          )) / lag(sum(t.amount))
               over(partition by p.product_id
                    order by to_char(
                      sale_date,
                      'YYYY-MM'
                   )
          ) * 100,
          2
       ) as mom_growth_pct  -- Month-over-month growth %
  from transactions t
  join products p
on t.product_id = p.product_id
 group by p.product_id,
          p.name,
          to_char(
             sale_date,
             'YYYY-MM'
          )
 order by p.product_id,
          month;





-- Distribution: Customer segmentation
select c.customer_id,
       c.name as customer_name,
       sum(t.amount) as total_spent,
       ntile(4)
       over(
           order by sum(t.amount) desc
       ) as quartile,       -- Divide customers into 4 groups
       cume_dist()
       over(
           order by sum(t.amount) desc
       ) as cumulative_distribution -- Cumulative percentile
  from transactions t
  join customers c
on t.customer_id = c.customer_id
 group by c.customer_id,
          c.name
 order by total_spent desc;



-- 3-month moving average sales per product
select p.product_id,
       p.name as product_name,
       to_char(
          sale_date,
          'YYYY-MM'
       ) as month,
       sum(t.amount) as monthly_sales,
       avg(sum(t.amount))
       over(partition by p.product_id
            order by to_char(
              sale_date,
              'YYYY-MM'
           )
          rows between 2 preceding and current row
       ) as moving_avg_3_month
  from transactions t
  join products p
on t.product_id = p.product_id
 group by p.product_id,
          p.name,
          to_char(
             sale_date,
             'YYYY-MM'
          )
 order by p.product_id,
          month;



select *
  from customers;


select *
  from products;


select *
  from transactions;