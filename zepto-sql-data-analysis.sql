create table zepto(
sku_id serial primary key,
category varchar(120),
name varchar(150) not null,
mrp numeric(8,2),
discountpercent numeric(5,2),
availableQuantity int,
discountedSellingPrice numeric(8,2),
weightInGms int,
outofstock boolean,
quantity int
);



--DATA EXPLORATION

--COUNT ROWS

select count(*) from zepto;

--SAMPLE DATA
select * from zepto
limit 10;


--NULL VALUES

select * from zepto
where name is null
or
mrp is null
or
discountpercent is null
or
availablequantity is null
or
discountedsellingprice is null
or
weightingms is null
or
outofstock is null
or
quantity is null;

--DIFFERENT PRODUCT CATEGORIES
select distinct category from zepto
order by category;

-- STOCK AND OUT OF STOCK PRODUCTS

select outofstock, count(sku_id)
from zepto 
group by outofstock;


--PRODUCT NAMES PRESENT MULTIPLE TIMES
select name, count(sku_id) as "Number of SKUs"
from Zepto
group by name
having count(sku_id) > 1
order by count(sku_id) desc;


--DATA CLEANING

-- CHECK PRODUCT WHOSE PRICE IS 0

select * from zepto
where mrp = 0
or
discountedsellingprice = 0;

delete from zepto where mrp = 0;


--CONVERT PAISE TO RUPEES

update zepto
set mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

select mrp, discountedsellingprice from zepto;


--BUSINESS PROBLEM SOLUTIONS
-- Q1. Find the top 10 best-value products based on the discount percentage.
select distinct name, mrp, discountpercent
from zepto
order by discountpercent desc
limit 10;

--Q2.What are the Products with High MRP but Out of Stock
select distinct name, mrp
from zepto
where outofstock is True
order by mrp desc
limit 6;
--Q3.Calculate Estimated Revenue for each category
select category, sum(discountedsellingprice*availablequantity) as total_revenue
from zepto
group by category
order by total_revenue;


-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
select distinct name, mrp, discountpercent
from zepto
where mrp > 500 and discountpercent < 10
order by mrp desc,discountpercent desc;


-- Q5. Identify the top 5 categories offering the highest average discount percentage.
select category , round(avg(discountpercent),2) as avg_discount
from zepto
group by category
order by avg_discount desc
limit 5;


-- Q6. Find the price per gram for products above 100g and sort by best value.
select distinct name, weightingms, discountedsellingprice,
round((discountedsellingprice/weightingms),2) as pricepergms
from zepto
where weightingms >= 100
order by pricepergms;

--Q7.Group the products into categories like Low, Medium, Bulk.
select distinct name, weightingms,
case
when weightingms < 1000 then 'low'
when weightingms < 5000 then 'Medium'
else 'Bulk'
end as weight_category
from zepto;


--Q8.What is the Total Inventory Weight Per Category 
select category, sum(weightingms*availablequantity) as totalweight
from zepto
group by category
order by totalweight;


