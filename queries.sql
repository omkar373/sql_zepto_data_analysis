select count(*) from zepto;

select * from zepto;

select * from zepto where category is null or name is null or mrp is null or discountPercent is null 
or availableQuantity is null or discountedSellingPrice is null or weightingms is null or outOfStock is null or quantity is null;

# different product categories
select category  from zepto group by category;

 #products in stock vs out of stock
 select outofstock, count(name) from zepto  group by outofstock limit 1; 
 
 #product names present multiple times
 select name ,count(*) from zepto group by name having count(*) >1  order by count(*) desc;
 
 # data cleaning
 
#products with price = 0
select name,mrp, discountedsellingprice from zepto where mrp=0 or discountedsellingprice=0 ;

DELETE FROM zepto
WHERE mrp = 0;

#   data analysis

-- Q1. Find the top 10 best-value products based on the discount percentage.

select name ,mrp,discountedsellingprice from zepto order by discountedsellingprice limit 10 ;

-- Q2.What are the Products with High MRP but Out of Stock
select  name,mrp , outofstock from zepto where outofstock="true" order by mrp desc limit 20;

-- Calculate Estimated Revenue for each category

select category , sum(discountedsellingprice* availableQuantity) as total_revenue
from zepto 
group by category
order by total_revenue desc ;

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%

select name, mrp, discountpercent  from zepto where mrp >500 and discountpercent <10;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.

select category ,avg(discountpercent) from zepto group by category;

-- Q6. Find the price per gram for products above 100g and sort by best value.

select name,discountedsellingprice ,weightingms, 
round(discountedsellingprice /weightingms,2) as price_per_grams 
from zepto where weightingms >100
 order  by price_per_grams;
 
 -- Q7.Group the products into categories like Low, Medium, Bulk.
 select category ,weightingms ,
 case
 when weightingms<1000 then 'low'
 when weightingms<5000 then 'medium'
 else 'bulk'
 end as Weight_category
 from zepto;
 
 -- Q8.What is the Total Inventory Weight Per Category 
 SELECT category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;

-- Inventory Analysis
-- 1.Low-stock products (less than 10)
select name, availablequantity from zepto where  availablequantity <10;

-- 2.Total stock value
select SUM(availablequantity * discountedsellingprice) as total_inventry_value from zepto;

-- Rank products by discount
select name , discountpercent  ,row_number () over(order by discountpercent desc )as rn from zepto;

-- Category-wise top 3 highest value products
select * from 
(select category,(availablequantity*discountedsellingprice) as value,
row_number()over(partition by category order by (availablequantity*discountedsellingprice) desc)as rn from zepto )t
where rn <4;

-- Find the top 3 highest discounted products in each category
select * from
(select category ,name,
discountpercent, row_number() over (partition by category order by discountpercent desc )as rn from zepto) t
where rn <4; 

-- Calculate revenue loss if everything sells at discounted price
-- Loss = (MRP – discountedPrice) * availablequantity

select name,(mrp -discountedsellingprice) * availablequantity as revenue_loss 
from zepto order by revenue_loss desc;

-- Find the % discount for each product and categorize it

select category ,name, discountpercent ,
case
when discountpercent>40 then 'high discount'
when discountpercent between 20 and 40 then  "medium discount"
else "low discount"
end as discount_category
from zepto;