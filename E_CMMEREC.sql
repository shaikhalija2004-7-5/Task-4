------------------------------1ST TABLE
create table ORDERS (
	ORDER_ID VARCHAR(100),
	ORDER_DATE DATE,
	CUSTOMER_NAME VARCHAR (100),
	STATE VARCHAR (100),
	CITY VARCHAR(100)
)

SELECT * FROM ORDERS

--------------------------------2nd table
create table order_details(
	order_id varchar (100),
	amount int,
	profit int,
	quantity int,
	category varchar (100),
	sub_category varchar (100)
)

select * from order_details

--------------------------------3rd table

create table sales_target (
	category varchar(100),
	target int
)
select * from sales_target

----------------------------------------- select , where ,order by , group by
select category , sum(profit) from order_details 
group by category having sum(profit) >0 order by sum(profit) asc

select* from order_details order by profit desc limit 1

------------------------------------------ inner join
select 
	o.order_id,
	o.order_date ,
	o.customer_name ,
	od.category,
	od.sub_category,
	od.amount,
	od.profit,
	od.quantity
from orders as o
inner join order_details as od
on o.order_id = od.order_id
	

------------------------------------------ left join
SELECT * FROM ORDERS;
select * from order_details;
select * from sales_target

select 
	o.order_id,
extract (year from o.order_date) as year,
	o.customer_name, 
	od.amount,
	od.profit
from orders as o
left join order_details as od
on o.order_id = od.order_id

------------------------------------------ left join
select 
	o.order_id,
extract (year from o.order_date) as year,
	o.customer_name, 
	od.amount,
	od.profit
from orders as o
right join order_details as od
on o.order_id = od.order_id
where profit >0
order by customer_name asc


------------------------------------------ subqueries
select * from orders where order_id
in (select order_id from order_details)

select * 
from order_details
where  exists (select category from sales_target)

----------------------------------------- VIEW
create view sub_category_totalprofit as (
select sub_category , sum(profit) from order_details 
group by sub_category having sum(profit) >0 order by sum(profit) asc)

select * from sub_category_totalprofit


------------------------------------------INDEX
create index on_category on order_details (category,sub_category)


select * 
from order_details
where category = 'Electronics' and sub_category = 'Phones'