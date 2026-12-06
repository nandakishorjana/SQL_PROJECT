drop table if exists retail_sales;

--Creating a new table called retail_sales
create table retail_sales(
transaction_id int primary key,
sales_date date,
sale_time time,
customer_id int,
gender varchar(6),
age int,
category varchar(30),
price_per_unit int,
quantity int,
cogs float,
total_sale int
);

--show the table 
select * from retail_sales;

--Data Cleaning
--Finding rows with missing values 
select* from retail_sales
where transaction_id is null
or sales_date is null 
or sale_time is null 
or customer_id is null 
or gender is null 
or age is null 
or category is null 
or price_per_unit is null 
or quantity is null 
or cogs is null 
or total_sale is null;

--Deleting null from the rows
delete from retail_sales
where transaction_id is null
or sales_date is null 
or sale_time is null 
or customer_id is null 
or gender is null 
or age is null 
or category is null 
or price_per_unit is null 
or quantity is null 
or cogs is null 
or total_sale is null;

--replacing M with Male and F with Female in gender column
--showing distinct values of gender column
select distinct gender
from retail_sales;

--replacing M and F to Male and Female in gender column
update retail_sales
set gender='Male'
where gender='M';

UPDATE retail_sales
set gender='Female'
where gender='F';

--Verifying cleaned data 
select* from retail_sales;

--Buisness Questions
--Question-1: Sales on November 5, 2022 
select * from retail_sales
where sales_date= date'2022-11-05';

-- Question-2:Identify Clothing transactions with 
-- quantities greater than 2 during November 2022.
select * from retail_sales
where category='Clothing'
and quantity>2
and sales_date>='2022-11-01'
and sales_date<'2022-12-01';

--Question-3: Calculate total sales revenue and transaction counts for each category.
select category,
sum(total_sale) as total_sales_amount,
count(transaction_id) as Total_Transactions 
from retail_sales
group by category;

--Question-4:Calculate the average age of customers purchasing Beauty products.
select round(avg(age),2) from retail_sales
where category='Beauty';

--Question-5:Identify transactions with sales exceeding 1,000.
select  * from retail_sales
where total_sale>1000
order by total_sale desc;

--Question-6:Compare transaction counts by gender and product category.
select 
category,
gender,
count(transaction_id) as total_transaction
from retail_sales
group by category,gender;

--Question-7:Identify the best-selling month in each year based on total revenue.
WITH monthly_sales AS (
    SELECT
        EXTRACT(YEAR FROM sales_date) AS year,
        EXTRACT(MONTH FROM sales_date) AS month,
        SUM(total_sale) AS total_sales,
        RANK() OVER (
            PARTITION BY EXTRACT(YEAR FROM sales_date)
            ORDER BY SUM(total_sale) DESC
        ) AS rnk
    FROM retail_sales
    GROUP BY 1, 2
)
SELECT *
FROM monthly_sales
WHERE rnk = 1;
--Question-8: identify the five customers associated with the highest top 5 cumulative sales amount
select customer_id,
sum(total_sale) as total_sale
from retail_sales
group by customer_id
order by total_sale desc
limit 5;

--Question-9: understand how many distinct customers purchased from each 
--product category. 
select category,
count(distinct customer_id) as total_customer
from retail_sales
group by category;

--Question 10: summarize when transactions occur using the defined Morning,
--Afternoon, and Evening time ranges. 
select 
case
	when sale_time< TIME '12:00:00' then 'Morning'
	when sale_time< TIME '18:00:00' and sale_time>= TIME '12:00:00' then 'Afternoon'
	else 'Evening'
	end as shift,
	count(*) as total_orders
from retail_sales
group by shift
order by total_orders desc;