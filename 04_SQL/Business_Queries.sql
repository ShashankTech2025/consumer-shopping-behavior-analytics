USE customer_shopping_analysis;

-- Q1. Display all customer records.
SELECT * FROM customer_shopping;

-- Q2. Display Customer ID, Gender, Age and Purchase Amount.
SELECT `Customer ID`, Gender, Age, `Purchase Amount (USD)`
FROM customer_shopping;

-- Q3. Count the total number of customers.
SELECT COUNT(*) AS Total_Customers
FROM customer_shopping;

-- Q4. Display all unique product categories.
SELECT DISTINCT Category
FROM customer_shopping;

-- Q5. Display the top 10 highest purchase amounts.
SELECT *
FROM customer_shopping
ORDER BY `Purchase Amount (USD)` DESC
LIMIT 10;

-- Q6. Display all female customers.
SELECT *
FROM customer_shopping
WHERE Gender='Female';

-- Q7. Display customers with purchase amount greater than $80.
SELECT *
FROM customer_shopping
WHERE `Purchase Amount (USD)`>80;

-- Q8. Display customers from California.
SELECT *
FROM customer_shopping
WHERE Location='California';

-- Q9. Display subscribed customers.
SELECT *
FROM customer_shopping
WHERE `Subscription Status`='Yes';

-- Q10. Display customers who used a promo code.
SELECT *
FROM customer_shopping
WHERE `Promo Code Used`='Yes';

-- Q11. Find total revenue.
SELECT SUM(`Purchase Amount (USD)`) AS Total_Revenue
FROM customer_shopping;

-- Q12. Find average purchase amount.
SELECT ROUND(AVG(`Purchase Amount (USD)`),2) AS Average_Purchase
FROM customer_shopping;

-- Q13. Find maximum purchase amount.
SELECT MAX(`Purchase Amount (USD)`) AS Highest_Purchase
FROM customer_shopping;

-- Q14. Find minimum purchase amount.
SELECT MIN(`Purchase Amount (USD)`) AS Lowest_Purchase
FROM customer_shopping;

-- Q15. Find average review rating.
SELECT ROUND(AVG(`Review Rating`),2) AS Average_Rating
FROM customer_shopping;

-- Q16. Count customers by gender.
SELECT Gender,COUNT(*) AS Total_Customers
FROM customer_shopping
GROUP BY Gender;

-- Q17. Total sales by category.
SELECT Category,SUM(`Purchase Amount (USD)`) AS Sales
FROM customer_shopping
GROUP BY Category;

-- Q18. Average purchase by season.
SELECT Season,AVG(`Purchase Amount (USD)`) AS Avg_Purchase
FROM customer_shopping
GROUP BY Season;

-- Q19. Categories having sales greater than $30000.
SELECT Category,SUM(`Purchase Amount (USD)`) AS Sales
FROM customer_shopping
GROUP BY Category
HAVING Sales>30000;

-- Q20. Locations having more than 80 customers.
SELECT Location,COUNT(*) AS Customers
FROM customer_shopping
GROUP BY Location
HAVING Customers>80;

-- Q21. Classify purchase amount.
SELECT `Customer ID`,
CASE
WHEN `Purchase Amount (USD)`>=80 THEN 'High'
WHEN `Purchase Amount (USD)`>=50 THEN 'Medium'
ELSE 'Low'
END AS Spending_Level
FROM customer_shopping;

-- Q22. Classify review ratings.
SELECT `Review Rating`,
CASE
WHEN `Review Rating`>=4 THEN 'Excellent'
ELSE 'Average'
END AS Rating_Status
FROM customer_shopping;

-- Q23. Display customer subscription status.
SELECT `Customer ID`,
CASE
WHEN `Subscription Status`='Yes' THEN 'Subscriber'
ELSE 'Non-Subscriber'
END AS Customer_Type
FROM customer_shopping;

-- Q24. Categorize age groups.
SELECT Age,
CASE
WHEN Age<30 THEN 'Young'
WHEN Age BETWEEN 30 AND 50 THEN 'Adult'
ELSE 'Senior'
END AS Age_Group
FROM customer_shopping;

-- Q25. Check discount status.
SELECT `Customer ID`,
CASE
WHEN `Discount Applied`='Yes' THEN 'Discounted'
ELSE 'Regular Price'
END AS Discount_Status
FROM customer_shopping;

-- Q26. Convert category names to uppercase.
SELECT UPPER(Category)
FROM customer_shopping;

-- Q27. Convert location names to lowercase.
SELECT LOWER(Location)
FROM customer_shopping;

-- Q28. Display first three characters of location.
SELECT LEFT(Location,3)
FROM customer_shopping;

-- Q29. Count characters in category.
SELECT Category,LENGTH(Category)
FROM customer_shopping;

-- Q30. Concatenate category and season.
SELECT CONCAT(Category,' - ',Season) AS Product_Info
FROM customer_shopping;

-- Q31. Rank customers by purchase amount.
SELECT `Customer ID`,
`Purchase Amount (USD)`,
RANK() OVER(ORDER BY `Purchase Amount (USD)` DESC) AS Purchase_Rank
FROM customer_shopping;

-- Q32. Dense rank purchase amount.
SELECT `Customer ID`,
`Purchase Amount (USD)`,
DENSE_RANK() OVER(ORDER BY `Purchase Amount (USD)` DESC) AS Dense_Rank
FROM customer_shopping;

-- Q33. Row number by category.
SELECT Category,
`Customer ID`,
ROW_NUMBER() OVER(PARTITION BY Category) AS Row_Num
FROM customer_shopping;

-- Q34. Running total of sales.
SELECT `Customer ID`,
`Purchase Amount (USD)`,
SUM(`Purchase Amount (USD)`) OVER(ORDER BY `Customer ID`) AS Running_Total
FROM customer_shopping;

-- Q35. Average purchase by category.
SELECT Category,
`Purchase Amount (USD)`,
AVG(`Purchase Amount (USD)`) OVER(PARTITION BY Category) AS Avg_Category
FROM customer_shopping;

-- Q36. Customers spending above average.
SELECT *
FROM customer_shopping
WHERE `Purchase Amount (USD)`>(
SELECT AVG(`Purchase Amount (USD)`)
FROM customer_shopping);

-- Q37. Highest spending customer.
SELECT *
FROM customer_shopping
WHERE `Purchase Amount (USD)`=(
SELECT MAX(`Purchase Amount (USD)`)
FROM customer_shopping);

-- Q38. Category with maximum sales.
SELECT Category,SUM(`Purchase Amount (USD)`) AS Sales
FROM customer_shopping
GROUP BY Category
HAVING Sales=(
SELECT MAX(Sales)
FROM(
SELECT SUM(`Purchase Amount (USD)`) AS Sales
FROM customer_shopping
GROUP BY Category
) t);

-- Q39. Customers with above-average review rating.
SELECT *
FROM customer_shopping
WHERE `Review Rating`>(
SELECT AVG(`Review Rating`)
FROM customer_shopping);

-- Q40. Locations with above-average sales.
SELECT Location,SUM(`Purchase Amount (USD)`) AS Sales
FROM customer_shopping
GROUP BY Location
HAVING Sales>(
SELECT AVG(TotalSales)
FROM(
SELECT SUM(`Purchase Amount (USD)`) AS TotalSales
FROM customer_shopping
GROUP BY Location
)t);


