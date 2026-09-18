---Creating Tables

create table customers
  ( customer_id varchar(50) PRIMARY KEY,
    customer_name varchar(50),
	gender varchar(20),
	age int,
	city varchar (50),
	region varchar (25),
	signup_date date
);

create table products
(  product_id varchar(50) PRIMARY KEY,
   product_name varchar(50),
   category varchar(30),
   cost_price float,
   selling_price float
);


create table orders
(  order_id varchar(50) PRIMARY KEY,
   order_date date,
   customer_id varchar (50),
   payment_method varchar(25),
   order_status varchar(20),
   FOREIGN KEY (customer_id)
   REFERENCES customers(customer_id)
);



create table order_details
(  order_detail_id varchar(20) PRIMARY KEY,
   order_id varchar(50),
   product_id varchar(50),
   quantity int,
   unit_price float,
   dicount_pct float,
   sales_amount float,
   profit float,
   FOREIGN KEY (order_id)
   REFERENCES orders(order_id),
   FOREIGN KEY (product_id)
   REFERENCES products(product_id)
);


create table returns
(  return_id varchar(25) PRIMARY KEY,
   order_id varchar(50),
   return_date date,
   return_reason varchar(30),
   FOREIGN KEY (order_id)
   REFERENCES orders(order_id)
);


---Loading Data into Tables

select * from customers;


select * from products;


select * from orders;


select * from order_details;


select * from returns;


---Checking Total Records

select 'customers' as table_name, count(*) as total_rows from customers

union all

select 'products' as table_name, count(*) as total_rows from products

union all

select 'orders' as table_name, count(*) as total_rows from orders

union all

select 'order_details' as table_name, count(*) as total_rows from order_details

union all

select 'returns' as table_name, count(*) as total_rows from returns;


---Checking Duplicate Records

select customer_id, count(*) as duplicate_count
from customers
group by customer_id
having count(*)>1;


select order_id, count(*) as duplicate_count
from orders
group by order_id
having count(*)>1;


select product_id, count(*) as duplicate_record
from products
group by product_id
having count(*)>1;


select order_detail_id, count(*) as duplicate_record
from order_details
group by order_detail_id
having count(*)>1;


select return_id, count(*) as duplicate_record
from returns
group by return_id
having count(*)>1;


---Checking Null Values

select sum(case when customer_id is null then 1 else 0 end),
sum(case when customer_name is null then 1 else 0 end),
sum(case when gender is null then 1 else 0 end),
sum(case when age is null then 1 else 0 end),
sum(case when city is null then 1 else 0 end),
sum(case when region is null then 1 else 0 end),
sum(case when signup_date is null then 1 else 0 end)
from customers;

---Foreign Key Validation

select o.order_id,c.customer_id
from orders o 
left join customers c
on o.customer_id= c.customer_id
where c.customer_id is null;


select o.order_id,od.order_id
from orders o 
right join order_details od
on o.order_id= od.order_id
where o.order_id is null;


select p.product_id,od.product_id
from products p 
left join order_details od
on p.product_id= od.product_id
where p.product_id is null;


---Basic Business Data Check

select 
     min(order_date) as first_order_date,
     max(order_date) as recent_order_date,
	 count(distinct order_id) as unique_customers
from orders;


---Total Customers
select count(*) as total_customers from customers;


---Total Orders
select count(*) as total_orders from orders;


---Checking Orders Status
select order_status,count(*)
from orders
group by order_status;


---Delivered Orders
select count(*) as total_delivered_orders
from orders
where order_status= 'Delivered';


---Total Revenue
select round(sum(od.sales_amount::numeric),2) as total_revenue
from orders o 
join order_details od
on o.order_id= od.order_id
where o.order_status= 'Delivered';



---Total Profit
select round(sum(od.profit::numeric),2) as total_profit
from orders o 
join order_details od
on o.order_id= od.order_id
where o.order_status= 'Delivered';


---Average Order Value
select round(sum(od.sales_amount::numeric)/(count(distinct o.order_id)) ,2) as average_order_value
from orders o 
join order_details od
on o.order_id= od.order_id
where o.order_status= 'Delivered';


---Category wise Revenue
select p.category, round(sum(od.sales_amount::numeric),2) 
from order_details od
join orders o
on o.order_id= od.order_id
join products p
on od.product_id=p.product_id
where o.order_status= 'Delivered'
group by 1
order by 2 desc;


---Profit and Revenue
select p.category, round(sum(od.profit::numeric),2) as "Profit", 
round(sum(od.sales_amount::numeric),2) as "Revenue",
round((sum(od.profit::numeric)/sum(od.sales_amount::numeric)*100),2) as profit_margin_pct
from order_details od
join orders o
on o.order_id= od.order_id
join products p
on od.product_id=p.product_id
where o.order_status= 'Delivered'
group by 1
order by 2 desc;


---Monthly Sales Trend
select extract(year from o.order_date) as sales_year,
extract(month from o.order_date) as sales_month,
round(sum(od.sales_amount::numeric),2) as revenue
from orders o
join order_details od
on o.order_id= od.order_id
where o.order_status= 'Delivered'
group by 1,2
order by 1,2;


---Region wise Revenue
select c.region,
round(sum(od.sales_amount::numeric),2) as revenue,
round(sum(od.profit::numeric),2) as profit 
from orders o
join order_details od
on o.order_id= od.order_id
join customers c
on c.customer_id= o.customer_id
where o.order_status= 'Delivered'
group by 1;


---Top 10 Cutomers
select c.customer_id,c.customer_name,
round(sum(od.sales_amount::numeric),2) as revenue,
round(sum(od.profit::numeric),2) as profit 
from orders o
join order_details od
on o.order_id= od.order_id
join customers c
on c.customer_id= o.customer_id
where o.order_status= 'Delivered'
group by 1,2
order by 3 desc
limit 10;


---Top 10 Products
select p.product_id,p.product_name,p.category,
sum(quantity) as units_sold,
round(sum(od.sales_amount::numeric),2) as revenue,
round(sum(od.profit::numeric),2) as profit 
from orders o
join order_details od
on o.order_id= od.order_id
join products p
on p.product_id= od.product_id
where o.order_status= 'Delivered'
group by 1,2,3
order by 5 desc
limit 10;


---Payment Method Analysis
select payment_method,
count(*) as total_orders
from orders
where order_status= 'Delivered'
group by payment_method
order by 2 desc;

---Return Analysis
select return_reason,
count(*) as total_returns
from returns
group by 1
order by 2 desc;


---Return Rate
select count(distinct o.order_id) as total_orders,
count(distinct r.order_id) as total_returns,
round(count(distinct r.order_id)*100.0/count(distinct o.order_id),2) as return_rate_pct
from orders o
left join returns r
on o.order_id=r.order_id;





















