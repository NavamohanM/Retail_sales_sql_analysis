create database retail;

use retail;

drop table if exists retail_sales ;

create table retail_sales(
transactions_id int primary key,
sale_date date,
sale_time time,
customer_id int,
gender varchar(50),
age int,
category varchar(50),
price_per_unit float,
quantity int,
cogs float,
total_sales float);

select * from retail_sales;
/*Data Cleaning process*/

select * from retail_sales where transactions_id is Null;

select * from retail_sales where transactions_id  is null 
or sale_date is null or sale_time is null or customer_id is null or gender is null
 or age is null or category is null or quantity is null or price_per_unit is null or cogs is null
 or total_sales is null;
 
delete from retail_sales where transactions_id  is null 
or sale_date is null or sale_time is null or customer_id is null or gender is null
 or age is null or category is null or quantity is null or price_per_unit is null or cogs is null
 or total_sales is null;
 set sql_safe_updates=0;
 
 select distinct gender from retail_sales;
 
 update retail_sales set gender='Male' where gender='M';
 update retail_sales set gender='Female' where gender='F';
 
 select * from retail_sales;


/*Question 1. Sales on November 5, 2022*/
 select * from retail_sales where sale_date='05-11-2022'; 
 
 
 /*Question 2. Clothing transactions with quantity greater than 2 in November 2022*/
 select * from retail_sales where category='Clothing'and quantity>2
 and sale_date<='05-11-2022' and sale_date>='05-11-2022' order by quantity;
 
 /*Question 3. Sales revenue and transaction count by category*/
 select category ,sum(total_sales) as net_sales,count(transactions_id)  as total_orders
 from retail_sales  group by category;
 
 /*Question 4. Average age of Beauty customers*/
 select round(avg(age),2) as avg_age from retail_sales where category='Beauty';
 
/*Question 5. Transactions with total sales greater than 1,000*/
select * from retail_sales  where total_sales>1000 order by total_sales desc;

/*Question 6. Transaction count by gender and category*/
select category , gender,count(transactions_id) as total_transactions
from retail_sales group by gender,category;

/*Question 7. Best-selling month in each year*/
with monthly_sales as(
select extract(
year from str_to_date(sale_date,'%d-%m-%y')) as year,
extract(month from str_to_date(sale_date,'%d-%m-%y'))as month,
sum(total_sales)as total_sales,
rank()over(partition by extract(year from str_to_date(sale_date,'%d-%m-%y'))
order by sum(total_sales) desc) as rnk
from retail_sales 
group by year,month)
select *from monthly_sales where rnk=1;

/*Question 8. Top five customers by total sales*/
select customer_id,sum(total_sales) as total_sales from retail_sales 
group by customer_id order by total_sales desc limit 5;

/*Question 9. Unique customers by category*/
select category,count(distinct customer_id) as unique_customers
 from retail_sales group by category 
 order by unique_customers desc;
 
/* Question 10. Transactions by time-of-day shift*/
 select 
 case when sale_time<'12:00:00' then 'Morning'
 when sale_time<'18:00:00' then 'Afternoon'
 else 'Evening'
 end as shift,
 count(*)
 as total_orders from retail_sales group by shift 
 order by total_orders desc;
 
 

