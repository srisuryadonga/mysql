use pda_90;
select curdate() as curdatee,
    CURRENT_DATE() AS CURDATE,
    CURRENT_TIMESTAMP() AS CRTNTIME_STAMP,
    CURRENT_TIME() AS CRTNTIME,
    CURRENT_TIME() AS CRNTTIME,
    CURRENT_USER() AS CRNT_USER;
    
    SELECT*FROM ECOMMERCE_DATA;
    
    SELECT YEAR ("2026-01-01") AS YEAR,
           MONTH ("2026-01-01" ) AS MONTH,
           DAY ("2026-01-01") AS DAY,
           monthname("2026-01-01") AS MONTH_NAME,
           dayname("2026-01-01") AS DAY_NAME,
           dayofmonth("2026-01-01") AS DAY_OF_MONTH; 
           
SELECT DATE_ADD("2026-07-20", INTERVAL 5 DAY),
       DATE_ADD("2026-07-20", INTERVAL 5 MONTH),
       DATE_ADD("2026-07-20", INTERVAL 5 YEAR),
       date_sub("2026-07-20", INTERVAL 5 YEAR),
       DATE_SUB("2026-07-20", INTERVAL 5 DAY);
       
SELECT str_to_date("01-01-2026","%d-%m-%Y"),
       str_to_date("01-01-26","%d-%m-%y") as datee,
       str_to_date("01/01/26","%d/%m/%y") as datee;
       
update  ecommerce_data
set order_date = str_to_date(order_date,"%d-%m-%Y");
set sql_safe_updates=0;
alter table ecommerce_data
modify order_date date;
desc ecommerce_data;

select date_format(order_date,"%b") as month_name,
      round(sum(sales)) as total_sales
      from ecommerce_data
      group by date_format(order_date,"%b");
	
select date_format(order_date,"%b-%Y") as datee,
       round(sum(sales)) as total_sales
       from ecommerce_data
       group by date_format(order_date,"%b-%Y");
 use pda_90;      
select weekday(order_date) as weekdayy,
	   round(sum(sales)) as total_sales
        from ecommerce_data
       group by weekday(order_date);
       
select weekday(order_date) in (1,7) as weekend_orders,
	   round(sum(sales)) as total_sales
       from ecommerce_data
       group by weekday(order_date) in (1,7);
       
select order_date from ecommerce_data
where quarter(order_date)=1;

select product_name from ecommerce_data
where week(order_date)=10;

select year(order_date) as yearr,
		   round(sum(sales)) as total_sales
           from ecommerce_data
           group by year(order_date);
           
select month(order_date) as monthh,
       round(sum(sales)) as total_sales
       from ecommerce_data
       group by month(order_date);
       
select month(order_date) as monthh,
            round(sum(profit)) as total_profit
            from ecommerce_data
            group by month(order_date);
            
select month(order_date) as monthh,
       count(sales) as total_orders
       from ecommerce_data
       group by month(order_date);
       
select month (order_date) as month,
     avg(sales) as avg_sales
     from ecommerce_data
     where quarter(order_date)=1
     group by month(order_date);
     
select weekday(order_date) as week_day_orders,
      round(sum(sales)) as total_sales
      from ecommerce_data
      group by weekday(order_date);
      
select weekday(order_date) as weekdayy,
      round(sum(profit)) as total_profit
      from ecommerce_data
      group by weekday(order_date);
      
select month(order_date),
     count(sales) as total_sales
     from ecommerce_data
     where quarter(order_date)=1
     group by month(order_date);
     
select month(order_date) as monthh,
       sum(quantity) as total_quantity
       from ecommerce_data
       group by month(order_date);
       
select month(order_date) as monthh,
       avg(discount) as avg_discount
       from ecommerce_data
       group by month(order_date);
       
select year(order_date,"2023"),
     round(sum(sales)) as total_sales
     from ecommerce_data
     group by year(order_date);
     
select monthname(order_date) as month_name,
       round(sum(sales)) as total_sales
       from ecommerce_data
       where month(order_date)=1
       group by monthname(order_date);
       
select month(order_date) as monthh,
            round(sum(sales)) as saless
            from ecommerce_data
            group by month(order_date)
            having sum(sales)>31000000;
            
select month(order_date) as monthh,
       sum(profit) as total_profit
       from ecommerce_data
       where quarter(order_date)=1
       group by month(order_date)
       having sum(profit)>27000000;
       
select weekday(order_date) as week_day,
           round(sum(sales)) as total_sales
           from ecommerce_data
           group by weekday(order_date)
           having count(order_date)>1100;
           
select month(order_date) as month_name,
       round(sum(sales)) as total_sales
       from ecommerce_data
       group by month(order_date)
       order by total_sales desc
       limit 1;

use pda_90;
select* from ecommerce_data;

select customer_name,sales,
        case 
             when sales>80000 then "platinum"
             when sales>50000 then "gold"
             when sales>30000 then "bronze"
             when sales>10000 then "silver"
             else
                "no regular"
                end as customer_type
                from ecommerce_data
                order by sales desc;
                
select category,
round(sum(sales)) as total_sales
from ecommerce_data
group by category;

select
    round(sum(case when category = "electronics" then sales else 0 end)) as electronics_sales,
    round(sum(case when category = "home appliances" then sales else 0 end)) as home_appliance_sales,
    round(sum(case when category = "fashion" then sales else 0 end)) as fashion_sales,
    round(sum(case when category = "furniture" then sales else 0 end)) as furniture_sales
from ecommerce_data;

select category,count(category)
from ecommerce_data
group by category;

select
    round(sum(case when category = "electronics" then 1 else 0 end)) as electronics_count,
    round(sum(case when category = "home appliances" then 1 else 0 end)) as home_appliance_count,
    round(sum(case when category = "fashion" then 1 else 0 end)) as fashion_count,
    round(sum(case when category = "furniture" then 1 else 0 end)) as furniture_count
from ecommerce_data;

select shipping_days,
    case 
    when shipping_days>5 then "late_delivery"
    when shipping_days>3 then "moderate_delivery"
    else
    "regular"
    end as delivery_status
    from ecommerce_data;
    
select payment_mode,
      case 
		when payment_mode = "card" then "online"
        when payment_mode = "upi" then "online"
        else
        "offline"
        end as status
        from ecommerce_data;
        
select region,shipping_days,
      case
      when region = "north" and shipping_days>3 then "regular"
      when region = "south" and shipping_days<3 then "premium"
      else
      "standard_delivery"
      end as delivery_status
      from ecommerce_data;
      
select
    case
       when sales>80000 then "platinum"
             when sales>50000 then "gold"
             when sales>30000 then "bronze"
             when sales>10000 then "silver"
             else
                "no regular"
                end as customer_type,
                count(*) as no_of_customers
                from ecommerce_data
                group by customer_type
                order by no_of_customers desc;              
 
   select
      case
         when payment_mode = "card" then "online"
        when payment_mode = "upi" then "online"
        else
        "offline"
        end as payment_type,
        count(*) as no_of_payments
        from ecommerce_data
        group by payment_mode,payment_type;
        
select 
        round(sum(case when order_status = "delivered" then 1 else 0 end )) as delivery_status,
        round(sum(case when order_status = "cancelled" then 1 else 0 end )) as cancelled_status,
        round(sum(case when order_status = "returned" then 1 else 0 end ))  as returned_status
        from ecommerce_data;
        
        

