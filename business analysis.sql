--SQL Business Analysis

--1.Total number of unique orders
SELECT
	COUNT(DISTINCT(order_id)) AS total_orders
FROM
	orders_mav;-- answer is 32313

--2. Total revenue generated
SELECT 
	ROUND(SUM(price_usd),2) AS total_revenue
FROM 
	orders_mav;--1938509.75

--3. Five products generating highest revenue
SELECT 
    products.product_name,
    ROUND(SUM(order_items.price_usd), 2) AS total_revenue
FROM 
	order_items 
JOIN 
	products 
ON	order_items.product_id = products.product_id
GROUP BY 
	products.product_name
ORDER BY 
	total_revenue DESC
LIMIT 4;--we only have 4 products so mr.fuzzy first>>love bear>>sugar panda and mini bear

--4. Product types that perform best
SELECT
    products.product_name,
    COUNT(order_items.order_item_id) AS items_sold,
    ROUND(SUM(order_items.price_usd), 2) AS revenue
FROM 
	order_items 
JOIN 
	products  
ON	order_items.product_id = products.product_id
GROUP BY 
	products.product_name
ORDER BY 
	revenue DESC;

--5. Marketing sources that generate the most website sessions?
SELECT
    utm_source,
    COUNT(*) AS total_sessions
FROM 
	website_sessions
GROUP BY
	utm_source
ORDER BY 
	total_sessions DESC;

--6. Device type that generates the most website traffic?
SELECT
    device_type,
    COUNT(*) AS total_sessions
FROM 
	website_sessions
GROUP BY 
	device_type
ORDER BY 
	total_sessions DESC;--desktop 327027 sessions

--7. The website session-to-order conversion rate?
SELECT
    ROUND(
        COUNT(DISTINCT (orders_mav.website_session_id)) * 100.0 /
        COUNT(DISTINCT (website_sessions.website_session_id)), 2
    ) AS conversion_rate
FROM 
	website_sessions 
LEFT JOIN 
	orders_mav
ON website_sessions.website_session_id = orders_mav.website_session_id;--6.83

--8. Total number and value of refunds
SELECT
    COUNT(*) AS total_refunds,
    ROUND(SUM(refund_amount_usd), 2) AS total_refund_value
FROM 
	order_item_refunds;-- total refunds = 1731 and total refunds value at $85338.69

--9. Months that recorded the highest and lowest revenue?
SELECT
    DATE_TRUNC('month', created_at) AS revenue_month,
    ROUND(SUM(price_usd), 2) AS monthly_revenue
FROM 
	orders_mav
GROUP BY 
	DATE_TRUNC('month', created_at)
ORDER BY
	monthly_revenue DESC;

--10. Average order value
SELECT
    ROUND(AVG(price_usd), 2) AS average_order_value
FROM 
	orders_mav;--59.99