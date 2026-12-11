--create database 
create database ecommerce;

--check complete data
select * from  ecommerce_order;

--select specific columns
select orderid,customerid,product,quantity,unitprice,totalprice
from ecommerce_order;

--total orders
select count(*) as total_orders from ecommerce_order;


--total revenue
select sum(totalprice) as total_revenue
from ecommerce_order;


--total quantity sold
select sum(quantity) as total_quantity_sold
from ecommerce_order;



--unique customers
select count(distinct customerid) as total_customers from ecommerce_order;

--count unique products
select count(distinct product) as total_products from ecommerce_order;

--orders with total price greaetr than 2000
select orderid,product,quantity,unitprice,totalprice from ecommerce_order
where totalprice >2000;

--orders with quantity greter then 3
select orderid,product,quantity,unitprice,totalprice from ecommerce_order
where quantity >3;

--delivered orders
select * from ecommerce_order
where orderstatus='Delivered';

--cancelled orders
select orderid,product,quantity,unitprice,totalprice from ecommerce_order
where orderstatus='Cancelled';

--highest order value
select orderid,product,quantity,unitprice,totalprice from ecommerce_order
order by totalprice desc;

--lowest order value
select orderid,product,quantity,unitprice,totalprice from ecommerce_order
order by totalprice asc;

--top 10 highest value orders
select orderid,product,quantity,unitprice,totalprice from ecommerce_order
order by totalprice desc
limit 10;


--top 10 products by number of orders
select product,count(*) as number_of_orders
from ecommerce_order
group by product
order by number_of_orders desc
limit 10;


--products by total quantity sold
select product,sum(quantity) as total_quantity_sold
from ecommerce_order
group by product
order by total_quantity_sold desc;


--products by total revenue
select product,sum(totalprice) as total_revenue
from ecommerce_order
group by product
order by total_revenue desc;


--average order value
select avg(totalprice) as average_order_value
from ecommerce_order;


--average unit price
select avg(unitprice) as average_unit_price
from ecommerce_order;


--average quantity per order
select avg(quantity) as average_quantity
from ecommerce_order;



--order by payment method
select paymentmethod,count(*) as number_of_orders
from ecommerce_order
group by paymentmethod
order by number_of_orders desc;



--revenue by payment method
select paymentmethod,count(*) as number_of_orders,
sum(totalprice) as total_revenue,
avg(totalprice) as average_order_value
from ecommerce_order
group by paymentmethod
order by total_revenue desc;


--orders by order status
select orderstatus,count(*) as number_of_orders
from ecommerce_order
group by orderstatus
order by number_of_orders desc;


--revenue by order status 
select orderstatus,count(*) as number_of_orders,
sum(totalprice) as total_revenue,
avg(totalprice)as average_order_value
from ecommerce_order
group by orderstatus
order by total_revenue desc;


--orders by referral source
select referralsource,count(*) as number_of_orders
from ecommerce_order
group by referralsource
order by number_of_orders desc;



--revenue by referral source
select referralsource,count(*) as number_of_orders,
sum(totalprice)as total_revenue,
avg(totalprice) as average_order_value
from ecommerce_order
group by referralsource
order by total_revenue desc;


--customer order analysis
select customerid,count(*) as number_of_orders
from ecommerce_order
group by customerid
order by number_of_orders;



--top 10 customers by revenue
select customerid,count(*) as number_of_orders,
sum(totalprice) as total_revenue,
avg(totalprice)as average_order_value
from ecommerce_order
group by customerid
order by total_revenue desc
limit 10;


--product performance
select product,count(*) as number_of_orders,
sum(quantity) as total_quantity_sold,
sum(totalprice) as total_revenue,
avg(unitprice)as average_unit_price,
avg(totalprice)as average_order_value
from ecommerce_order
group by product
order by total_revenue desc;


--products with revenue greater than 10000
select product,sum(totalprice) as total_revenue
from ecommerce_order
group by product
having sum(totalprice)>10000
order by total_revenue desc;


--high value orders
select orderid,customerid,product,quantity,totalprice
from ecommerce_order
where totalprice>=2000
order by totalprice desc;


--orders using coupons
select couponcode,count(*) as number_of_orders
from ecommerce_order
where couponcode is not null
group by couponcode
order by number_of_orders desc;


--orders with out coupon
select count(*) as orders_without_coupon
from ecommerce_order
where couponcode is null;


--revenue by coupon
select couponcode,count(*)as number_of_orders,
sum(totalprice) as total_revenue,
avg(totalprice) as average_order_value
from ecommerce_order
group by couponcode
order by total_revenue desc;


--high quantity orders
select orderid,product,quantity,totalprice
from ecommerce_order
where quantity >=4
order by quantity desc;


--high value products
select product,sum(totalprice) as total_revenue
from ecommerce_order
group by product
order by total_revenue desc
limit 10;


--low performing product
select product,count(*) as number_of_orders,
sum(totalprice) as total_revenue
from ecommerce_order
group by product
order by total_revenue asc
limit 10;


--business summary
select count(*) as total_orders,
count(distinct customerid) as total_customer,
count(distinct product) as total_products,
sum(quantity) as total_quantity_sold,
sum(totalprice) as total_revenue,
avg(totalprice) as average_order_value,
avg(unitprice) as average_unit_price
from ecommerce_order;