--creation of tables and their variables
--order_item_refunds
CREATE TABLE order_item_refunds (
	order_item_refund_id INT,
	created_at TIMESTAMP,
	order_item_id INT,
	order_id INT,
	refund_amount_usd NUMERIC(12,2)
	);

--orders_mav
CREATE TABLE orders_mav (
	order_id INT,
	created_at TIMESTAMP,
	website_session_id INT,
	user_id INT,
	primary_product_id SMALLINT,
	items_purchased SMALLINT,
	price_usd NUMERIC(12,2),
	cogs_usd NUMERIC(12,2),
	profit_usd NUMERIC(12,2)
	);

--order_items
CREATE TABLE order_items (
	order_item_id INT,
	created_at TIMESTAMP,
	order_id INT,
	product_id SMALLINT,
	is_primary_item SMALLINT,
	price_usd NUMERIC(12,2),
	cogs_usd NUMERIC(12,2),
	profit_usd NUMERIC(12,2)
	);

--products
CREATE TABLE products (
	product_id SMALLINT,
	created_at TIMESTAMP,
	product_name TEXT
	);

--website_pageviews
CREATE TABLE website_pageviews (
	website_pageview_id INT,
	created_at TIMESTAMP,
	website_session_id INT,
	pageview_url TEXT
	);

--website_sessions
CREATE TABLE website_sessions (
	website_session_id INT,
	created_at TIMESTAMP,
	user_id INT,
	is_repeat_session SMALLINT,
	utm_source TEXT,
	utm_campaign TEXT,
	utm_content TEXT,
	device_type TEXT,
	http_referer TEXT
	);
