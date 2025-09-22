-- Top 5 products by revenue per region per quarter
select region,
       to_char(
          sale_date,
          'YYYY-Q'
       ) as quarter,
       p.name as product_name,
       sum(t.amount) as total_revenue,
       rank()
       over(partition by region,
            to_char(
          sale_date,
          'YYYY-Q'
       )
            order by sum(t.amount) desc
       ) as product_rank
  from transactions t
  join customers c
on t.customer_id = c.customer_id
  join products p
on t.product_id = p.product_id
 group by region,
          to_char(
             sale_date,
             'YYYY-Q'
          ),
          p.name
having sum(t.amount) > 0
 order by region,
          quarter,
          product_rank;




-- Running cumulative sales totals per store each month
select store_id,
       to_char(
          sale_date,
          'YYYY-MM'
       ) as month,
       sum(amount) as monthly_sales,
       sum(sum(amount))
       over(partition by store_id
            order by to_char(
              sale_date,
              'YYYY-MM'
           )
          rows between unbounded preceding and current row
       ) as running_total
  from transactions
 group by store_id,
          to_char(
             sale_date,
             'YYYY-MM'
          )
 order by store_id,
          month;



-- Month-over-Month % growth by product
select p.name as product_name,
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
       ) as prev_month_sales,
       round(
          ((sum(t.amount) - lag(sum(t.amount))
                            over(partition by p.product_id
                                 order by to_char(
                                   sale_date,
                                   'YYYY-MM'
                                )
          )) / nullif(
             lag(sum(t.amount))
             over(partition by p.product_id
                  order by to_char(
                    sale_date,
                    'YYYY-MM'
                 )
             ),
             0
          )) * 100,
          2
       ) as growth_percent
  from transactions t
  join products p
on t.product_id = p.product_id
 group by p.product_id,
          p.name,
          to_char(
             sale_date,
             'YYYY-MM'
          )
 order by p.name,
          month;




-- Segment customers into quartiles by total spend
select c.customer_id,
       c.name as customer_name,
       c.region,
       sum(t.amount) as total_spend,
       ntile(4)
       over(
           order by sum(t.amount) desc
       ) as spend_quartile
  from customers c
  join transactions t
on c.customer_id = t.customer_id
 group by c.customer_id,
          c.name,
          c.region
 order by spend_quartile,
          total_spend desc;





-- 3-month moving average sales by store
select store_id,
       to_char(
          sale_date,
          'YYYY-MM'
       ) as month,
       sum(amount) as monthly_sales,
       round(
          avg(sum(amount))
          over(partition by store_id
               order by to_char(
                 sale_date,
                 'YYYY-MM'
              )
             rows between 2 preceding and current row
          ),
          2
       ) as moving_avg_3m
  from transactions
 group by store_id,
          to_char(
             sale_date,
             'YYYY-MM'
          )
 order by store_id,
          month;