create database zepto_project ;

use zepto_project ;

select * from zepto_v2 ;

alter table zepto_v2
add COLUMN sku_id INT AUTO_INCREMENT PRIMARY KEY first ;

select count(*) from zepto_v2 ;

-- null values
select * from zepto_v2
where name is null 
or
category is null
or
mrp is null
or
discountPercent is null
or
discountedSellingPrice is null
or
weightInGms is null
or
availableQuantity is null
or
outOfStock is null
or
quantity is null ;

-- diff product categories
select  distinct category
from zepto_v2
order by category ;

-- products in stock vs out of stock
select outofstock, count(sku_id)
from zepto_v2
group by outofstock ;

-- product names present multiple times

select name, count(sku_id) as "Number of SKUs"
from zepto_v2
group by name
having count(sku_id) > 1
order by "Number of SKUs" desc ;

-- products with price = 0
select * from zepto_v2
where mrp = 0;

SET SQL_SAFE_UPDATES = 0;

delete from zepto_v2
where mrp = 0 ;

--- CONVERT paise to rs
update zepto_v2
set mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0 ;

--- Q.1) Find out top 10 best value products based on discount percentage

select distinct name, mrp, discountPercent
from zepto_v2
order by discountPercent desc
limit 10 ;

select * from zepto_v2 ;

--- Q.2) which are products with high mrp but out of stock 

SELECT name, MAX(mrp) AS Highest_MRP
FROM zepto_v2
WHERE TRIM(UPPER(outOfStock)) = 'TRUE'
GROUP BY name
ORDER BY Highest_MRP DESC;

--- Q.3) Calculate estimated revenue for each category

select category, sum(discountedSellingPrice * availableQuantity) total_revenue
from zepto_v2
group by category
order by total_revenue ;

--- Q.4) Find all products where  mrp >500 and discount < 10%

select distinct name, mrp, discountPercent
from zepto_v2
where mrp > 500 and discountPercent <10 
order by  mrp desc, discountPercent desc;

--- Q.5) Find top 5 categories offering highest avg discount percentage

select Category, round(avg(discountPercent),2) Avgdiscount
from zepto_v2
group by Category
order by Avgdiscount desc limit 5 ;

--- Q.6) Find price per gram for products whose weight > 100gm and sort by best value

select distinct name, weightinGms, discountedSellingPrice,
round((discountedSellingPrice/weightinGms) ,2 ) Price_per_gm
from zepto_v2
where weightinGms >=100
order by Price_per_gm ;

--- Q.7) Group the products into low, medium, bulk acc. to their weight
select distinct name, weightinGms,
case when  weightinGms <1000 then 'Low'
when weightinGms<5000 then 'Medium'
else 'Bulk'
end as weight_category
from zepto_v2 ;

--- Q.8) What is the total inventory weight per category

select Category, sum(weightinGms * availableQuantity) Total_weight
from zepto_v2
group by Category
order by Total_weight;