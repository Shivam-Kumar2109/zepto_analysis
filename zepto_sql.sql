CREATE TABLE zepto (
	product_id               SERIAL PRIMARY KEY,
    category                 VARCHAR(100),
    name                     VARCHAR(150) not null,
    mrp                      NUMERIC(10,2),
    discountpercent          NUMERIC(5,2),
    availablequantity        INTEGER,
    discountedsellingprice   NUMERIC(10,2),
    weightingms              INTEGER,
    outofstock               BOOLEAN,
    quantity                 INTEGER
);

--show the all data 
select * from zepto;

-- count the total row of data
select count(*) from zepto;

-- delete the rtable of data reset the index
TRUNCATE TABLE zepto RESTART IDENTITY;

-- checking thd=e data is in null

SELECT *
FROM zepto
WHERE 
    category IS NOT NULL
 OR name IS NOT NULL
 OR mrp IS NOT NULL
 OR discountpercent IS NOT NULL
 OR availablequantity IS NOT NULL
 OR discountedsellingprice IS NOT NULL
 OR weightingms IS NOT NULL
 OR outofstock IS NOT NULL
 OR quantity IS NOT NULL;

-- sselct differernt category in data:

select Distinct category from zepto;

-- products in stock vs out of stock

select outofstock , count(product_id )
from zepto
group by outofstock;

-- products name present in the data

select name, count(product_id) as count_products
from zepto
group by name
having count(product_id) >1
order by count_products desc;

-- data cleaning 

--product with zero price

select * from zepto 
where mrp=0;

delete from zepto
where mrp=0;

-- convert paisa to rupees

update zepto
set mrp=mrp/100.00,
discountpercent=discountpercent/100.00;

select mrp, discountpercent from zepto;

--Q1. find the top 10 best value products based on the discount pwerrcentage

 Select distinct name, discountpercent from zepto
 order by discountpercent desc
 limit 10;
 
--Q2. what are the products with High Mrp but out of stock
select distinct name, mrp, outofstock 
from zepto
where outofstock=True and mrp>30
order by mrp desc;

--Q3. calculate Estimate Revenue for each category

select category,
sum(discountpercent * availablequantity) as total_revenue
from zepto 
group by category 
order by total_revenue ; 

--Q4.find the products where mrp is grater then 500 and discount is less than 10%

select distinct name , mrp, discountpercent
from zepto
where mrp >500 and discountpercent < 0.10
order by mrp desc ;

--Q5. identify the top 5 categories offereing the highest average discount percentage

select category, avg(discountpercent) as high_avg
from zepto
group by category 
order by high_avg desc;

--Q6. Find the price per gram for products above 100g, and sort by best value

select distinct name , weightingms, discountedsellingprice ,
ROUND(discountedsellingprice/weightingms,2) as price_per_gram
from zepto
where weightingms > 100 
order by price_per_gram desc;

--Q7. Group the  products into categories like low, medium, bulk

select distinct name, weightingms,
case when weightingms < 1000 then 'Low'
	when weightingms <5000 then 'Medium'
	else 'Bulk'
	End as weight_category
from zepto;

--Q8. what is the total inventory wieght per category

select category ,
sum(weightingms * availablequantity) as total_weight
from zepto
group by category 
order by total_weight;