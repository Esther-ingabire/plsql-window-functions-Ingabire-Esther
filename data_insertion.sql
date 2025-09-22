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




select *
  from customers;


select *
  from products;