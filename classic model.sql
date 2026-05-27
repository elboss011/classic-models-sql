use classicmodels;
show tables;
describe courses;
describe customers;
describe employees;
describe offices;
describe orderdetails;
describe orders;
describe payments;
describe productlines;
describe products;
describe professor;
describe students ;

use classicmodels;
select count(*) as total_customers from customers;
select count(*) as total_orders from orders;
select count(*) as total_products from products;

select p.productname,sum(od.quantityordered) as total_sold 
from products p
join orderdetails od on p.productcode = od.productcode
group by p.productname 
order by total_sold desc limit 10;

select p.productline,
sum(od.quantityordered*od.priceeach)as revenue 
from products p 
join orderdetails od on p.productcode = od.productcode
group by p.productline 
order by revenue desc;

select customername ,
sum(amount) as total_paid 
from customers 
join payments using (customernumber )
group by customername 
order by total_paid desc 
limit 10 ;

select productname , 
total_sold,
round(total_sold * 100.0 / sum( total_sold) over(),2 )as percentage
from(
select p.productname ,
 sum(od.quantityordered) as total_sold 
from products p
join orderdetails od on p.productcode = od.productcode 
group by p.productname 
)as sales;

with unpaid_customers as (
select distinct c.customername ,
o.ordernumber ,
o.orderdate
from customers c 
join orders o on c.customernumber = o.customernumber 
left join payments p on c.customernumber = p.customernumber 
where p.customernumber is null)
select*from unpaid_customers
order by orderdate ;

select customername ,
sum(amount) as total_paid ,
case
when sum(amount)>100000 then 'vip'
when sum(amount)>50000 then 'regular'
else 'small'
end as customer_tier
from customers 
join payments using(customernumber)
group by customername 
order by total_paid desc;

