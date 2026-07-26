use pda_90;
CREATE TABLE customer_orders(
Order_ID INT,
Customer_Name VARCHAR(30),
Product VARCHAR(30),
Category VARCHAR(30),
Order_Date DATE,
Quantity INT,
Sales DECIMAL(10,2)
);

INSERT INTO customer_orders VALUES
(101,'Rahul','Laptop','Electronics','2024-01-05',1,65000),
(102,'Rahul','Mouse','Electronics','2024-01-05',2,1200),
(103,'Priya','Laptop','Electronics','2024-01-10',1,65000),
(104,'Priya','Keyboard','Electronics','2024-01-10',1,2500),
(105,'Arjun','Shoes','Fashion','2024-02-15',2,4000),
(106,'Sneha','Shoes','Fashion','2024-02-18',1,2000),
(107,'Sneha','Bag','Fashion','2024-02-18',1,2500),
(108,'Kiran','Laptop','Electronics','2024-03-01',1,65000),
(109,'Kiran','Laptop','Electronics','2024-03-15',1,65000),
(110,'Anjali','TV','Electronics','2024-03-20',1,45000),
(111,'Rahul','TV','Electronics','2024-04-01',1,45000),
(112,'Priya','Mouse','Electronics','2024-04-05',1,600);

select customer_name
from customer_orders
where product = "laptop"
group by customer_name;

select customer_name
from customer_orders
where product="shoes"
group by customer_name;

select customer_name
from customer_orders
where product= "laptop"
group by customer_name
having count(*)>1;

select customer_name
from customer_orders
where product = "laptop"
group by customer_name
having count(*)>1;

select product,
count(product)
from customer_orders
group by product
having count(product)>2;

select customer_name,
round(sum(sales)) as total_sales
from customer_orders
group by customer_name
having round(sum(sales))>100000;

select customer_name,
count(product)
from customer_orders
group by customer_name
having count(product)>2;

select product,
round(sum(sales)) as total_sales
from customer_orders
group by product
having round(sum(sales))>50000;

select customer_name
from customer_orders
where month(order_date) = 1
group by customer_name;

select month(order_date),
round(sum(sales)) as total_sales
from customer_orders
group by month(order_date);

select customer_name
from customer_orders
where quarter(order_date)=1
group by Customer_Name;

select year(order_date),
round(sum(sales)) as total_sales
from customer_orders
where year(Order_Date)=2024
group by order_date;

select dayname(order_date) as weekdayy,
count(*) as total_orders
from customer_orders
where dayname(order_date)<5
group by dayname(order_date);

select sales,
dayname(order_date)
from customer_orders
where dayname(order_date) = "monday"
limit 1;

select sales,
    case
    when sum(sales) >=60000 then "high" 
    when sum(sales) >=20000 then"medium"
    else "low"
    end as categorize_sales
    from customer_orders
    group by sales
    order by sales desc;
    
    select customer_name,
     sum(sales) as total_sales,
     case
       when sum(sales)>=100000 then "premium"
       when sum(sales)>=50000 then "gold"
       else "silver"
       end as categorize_customer
       from customer_orders
       group by customer_name
       order by sum(sales) desc;
       
       select product,
       count(customer_name) as total_customers
       from customer_orders
	   group by product
       having count(customer_name)>1;

select product,
sum(sales) as total_sales
from customer_orders
group by product
order by sum(sales) desc
limit 1;

select month(order_date),
sum(sales) as total_sales
from customer_orders
group by month(order_date)
order by sum(sales) desc
limit 1;

select customer_name,
cast(order_date as date),
count(*)
from customer_orders
group by customer_name,
cast(order_date as date)
having count(*)>1;








