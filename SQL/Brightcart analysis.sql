SELECT * FROM marketing_spend;
SELECT * FROM products;
SELECT * FROM orders;

/* Q1: What is the average profit margin by product category?
		Which categories are the most and least profitable, and what is driving the difference? */

SELECT 
    primary_category,
    ROUND(SUM(profit)/SUM(net_revenue) * 100, 2) AS profit_margin,
    ROUND(SUM(product_cost)/SUM(gross_revenue) * 100, 2) AS total_product, 
    ROUND(SUM(shipping_cost)/SUM(gross_revenue) * 100,2) AS total_shippingCost,
    ROUND(SUM(refund_amount)/SUM(gross_revenue) * 100,2) AS total_refund,
    ROUND(SUM(discount_amount)/SUM(gross_revenue) * 100,2) AS total_discount
FROM orders
GROUP BY primary_category
ORDER BY 2 DESC; -- Books has the least profit margin because of it highest shipping cost.

/* Q2: How does profitability differ across sales channel. 
		Which channel has the best and the worst profit per order after accounting for platform fee. */

SELECT 
    `channel`,
    ROUND(SUM(profit)/SUM(net_revenue) * 100, 1) AS profit_margin_pct,
    COUNT(order_id) AS total_order,
    ROUND(AVG(profit), 2) AS avg_profit
FROM orders
GROUP BY `channel`
ORDER BY 2 DESC;

-- Q3: What is the return rate by category and channel? 
-- Estimate how much total revenue was lost to returns over the analysis period.(kpi)

WITH channel_CTE AS(
SELECT 
    primary_category,
    `channel`,
    ROUND(SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) * 100 /COUNT(*),1)  AS return_rate
FROM
    orders
GROUP BY 1, 2
ORDER BY 3 DESC)
	SELECT 
		primary_category,
		SUM(CASE WHEN `channel` = 'Social Commerce' THEN return_rate END) AS 'Social Commerce',
		SUM(CASE WHEN `channel` = 'Marketplace' THEN return_rate END) AS 'Marketplace',
		SUM(CASE WHEN `channel` = 'Website' THEN return_rate END) AS 'Website',
		SUM(CASE WHEN `channel` = 'Mobile App' THEN return_rate END) AS 'Mobile App'
	FROM channel_CTE
    GROUP BY primary_category;

-- Q4: Analyze the marketing spend data: 
-- Which advertising platform delivers the best ROAS (Return on Ad Spend)? 

SELECT
    platform,
    ROUND(AVG(roas), 2) AS avg_roas
FROM marketing_spend
GROUP BY platform
ORDER  BY 2 DESC;

-- Are there any platforms where the company is spending money but not getting a positive return?    

SELECT platform, `month`, roas
FROM marketing_spend
ORDER BY roas;





