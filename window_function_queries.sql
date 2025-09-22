-- Ranking customers by total revenue using multiple ranking functions
select c.customer_id,
       c.name as customer_name,
       sum(t.amount) as total_revenue,
       row_number()
       over(
           order by sum(t.amount) desc
       ) as row_num,    -- Unique sequential number
       rank()
       over(
           order by sum(t.amount) desc
       ) as rank_num,   -- Same revenue gets same rank
       dense_rank()
       over(
           order by sum(t.amount) desc
       ) as dense_rank, -- No gaps in rank
       round(
          percent_rank()
          over(
              order by sum(t.amount) desc
          ),
          2
       ) as percent_rank -- Relative rank 0-1
  from transactions t
  join customers c
on t.customer_id = c.customer_id
 group by c.customer_id,
          c.name
 order by total_revenue desc;


-- Interpretation:
-- ROW_NUMBER() assigns a unique sequential number to each customer, ignoring ties.
-- RANK() assigns the same rank to customers with equal revenue but leaves gaps in the sequence.
-- DENSE_RANK() also handles ties but does not leave gaps.
-- PERCENT_RANK() shows each customer’s relative position between 0 and 1.
-- Use case: Identify top-spending customers for loyalty programs or targeted marketing.




-- Running sales totals and trends by month using ROWS vs RANGE
select to_char(
   t.sale_date,
   'YYYY-MM'
) as month,
       sum(t.amount) as monthly_sales,
       sum(sum(t.amount))
       over(
           order by to_char(
             t.sale_date,
             'YYYY-MM'
          )
          rows between unbounded preceding and current row
       ) as running_total_rows,
       sum(sum(t.amount))
       over(
           order by to_char(
             t.sale_date,
             'YYYY-MM'
          )
          range between unbounded preceding and current row
       ) as running_total_range,
       avg(sum(t.amount))
       over(
           order by to_char(
             t.sale_date,
             'YYYY-MM'
          )
          rows between 2 preceding and current row
       ) as moving_avg_3m,
       min(sum(t.amount))
       over() as min_monthly_sales,
       max(sum(t.amount))
       over() as max_monthly_sales
  from transactions t
 group by to_char(
   t.sale_date,
   'YYYY-MM'
)
 order by month;

-- Interpretation:
-- SUM() OVER ROWS computes cumulative totals row by row.
-- SUM() OVER RANGE computes cumulative totals for all rows with the same order value.
-- AVG() OVER ROWS BETWEEN 2 PRECEDING AND CURRENT ROW computes a 3-month moving average.
-- MIN() and MAX() return the lowest and highest monthly sales.
-- Use case: Track sales trends, smooth seasonality, and monitor peak vs. low periods.



-- Month-over-Month sales growth per store (with first month and zero handling)
with monthly_sales as (
   select t.store_id,
          to_char(
             t.sale_date,
             'YYYY-MM'
          ) as month,
          sum(t.amount) as sales
     from transactions t
    group by t.store_id,
             to_char(
                t.sale_date,
                'YYYY-MM'
             )
)
select store_id,
       month,
       sales as monthly_sales,
       lag(sales)
       over(partition by store_id
            order by month
       ) as prev_month_sales,
       lead(sales)
       over(partition by store_id
            order by month
       ) as next_month_sales,
       case
          when lag(sales)
               over(partition by store_id
                    order by month
          ) is null then
             null  -- First month
          when lag(sales)
               over(partition by store_id
                    order by month
          ) = 0 then
             null      -- Avoid division by zero
          else
             round(
                (sales - lag(sales)
                         over(partition by store_id
                              order by month
                )) / lag(sales)
                     over(partition by store_id
                          order by month
                ) * 100,
                2
             )
       end as growth_percent
  from monthly_sales
 order by store_id,
          month;


-- Interpretation:
-- LAG() gets the previous month’s sales for comparison.
-- LEAD() gets the next month’s sales.
-- growth_percent calculates the percentage change from the previous month.
-- Use case: Detect growth or decline trends per store to inform sales or operational decisions.


-- Segment customers into quartiles & cumulative distribution
select c.customer_id,
       c.name as customer_name,
       c.region,
       sum(t.amount) as total_spend,
       ntile(4)
       over(
           order by sum(t.amount) desc
       ) as quartile,
       round(
          cume_dist()
          over(
              order by sum(t.amount) desc
          ),
          2
       ) as cum_dist
  from customers c
  join transactions t
on c.customer_id = t.customer_id
 group by c.customer_id,
          c.name,
          c.region
 order by quartile,
          total_spend desc;

-- Interpretation:
-- NTILE(4) divides customers into four equal groups based on spending.
-- CUME_DIST() shows the cumulative percentile of each customer’s spending.
-- Use case: Segment customers for targeted marketing, VIP programs, or promotional campaigns.