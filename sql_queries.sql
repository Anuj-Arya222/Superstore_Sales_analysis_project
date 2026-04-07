create database Superstoredb;

use Superstoredb;

select * from superstoretb;

-- top performing sub categories 

select Category ,sum(Sales) as Total_sales from superstoretb
group by Category
order by Total_sales
limit 5;

-- Loss making products 
 select `Sub-Category`,sum(Profit) as Total_profit
 from superstoretb
 group by `Sub-Category`
 order by Total_profit
 limit 3;
 
 -- regional performance 
 select Region ,sum(Profit) as Total_profit
 from superstoretb
 group by Region
 order by Total_profit desc;
 
 --  Discount impact 
 select Discount ,avg(Profit) as avg_profit
 from superstoretb
 group by Discount
 order by avg_profit desc;
 
 -- category performance
 select Category,
 sum(Sales) as Total_sales,
 sum(Profit) as Total_profit
 from superstoretb
 group by Category;
 
 -- Region wise loss analysis 
 select Region ,`Sub-Category`,
 sum(Sales) as Total_sales,
 sum(Profit) as Total_profit
 from superstoretb
 Group by Region, `Sub-Category`
 order by Total_profit;
 
 -- Profit margin analysis
 select `Sub-Category`,
 round(sum(Profit)/sum(Sales),2) as Profit_margin
 from superstoretb
 group by `Sub-Category`
 order by Profit_margin;
 
 -- products Per Region 
 Select * from(
  select Region,`Sub-Category`,
  sum(Sales) as Total_Sales,
  Rank() over(partition by Region order by sum(Sales) desc) as rnk
  From superstoretb
  group by  Region,`Sub-Category`
 
 ) ranked
 where rnk<3;
 
 -- Discount Impact on profit 
 Select Discount ,
 count(*) as Orders,
 avg(profit) as avg_profit
 from superstoretb
 Group by Discount
 order by Discount;
 
 select * from superstoretb;
 
 
 -- Categorical performance by region 
 select Region ,Category ,
  sum(Sales) as Total_sales,
 sum(Profit) as Total_profit
 from superstoretb
 group by Region , Category
 order by Region,Total_profit desc;
 
 -- identifying wrost performance region 
SELECT Region,
       SUM(Profit) AS total_profit
FROM superstoretb
GROUP BY Region
ORDER BY total_profit ASC
LIMIT 1;
 
 -- high discount loss detection
 select `Sub-Category`,
 avg(Discount) as avg_discount,
 sum(Profit) as total_profit
 from superstoretb
 group by `Sub-Category`
 having avg_discount>0.3
 order by total_profit;
 
 -- Sales contribution 
 select `Sub-Category`,
 sum(Sales) as total_sales,
 round(sum(Sales)/(Select Sum(Sales) from superstoretb)*100,2) as contribution_pct
 from superstoretb
 group by `Sub-Category`
 order by contribution_pct desc;
 
 
