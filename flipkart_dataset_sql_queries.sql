-- create database flipkart_db;
-- use flipkart_db;
-- select * from products;
-- select * from products 
-- where brand='Apple';
-- SELECT * FROM products
-- WHERE price > 50000;
-- SELECT * FROM products
-- WHERE rating > 4;
-- SELECT AVG(price) FROM products;
-- SELECT MAX(price), MIN(price) FROM products;
-- 1. Which brands are overpriced relative to their ratings?
SELECT brand, AVG(price) AS avg_price, AVG(rating) AS avg_rating
FROM products
GROUP BY brand
HAVING avg_price > 50000 AND avg_rating < 3.8
ORDER BY avg_price DESC;
-- 2. Which brands provide best value for money?
SELECT brand, AVG(rating/price) AS value_score
FROM products
GROUP BY brand
ORDER BY value_score DESC
LIMIT 10;
-- 5. Which brands dominate high-end market?
SELECT brand, COUNT(*) AS premium_products
FROM products
WHERE price > 50000
GROUP BY brand
ORDER BY premium_products DESC;
-- 6. Which products are popular but poorly rated?
select * from products 
where rating< 3.5 And rating_count>	10000
order by rating_count DESC;
-- 7. Hidden gems (low price + high rating)
SELECT *
FROM products
WHERE price < 20000 AND rating > 4.3
ORDER BY rating DESC;
-- 8. Best selling configuration (RAM + Storage)
SELECT ram, storage, COUNT(*) AS total
FROM products
GROUP BY ram, storage
ORDER BY total DESC
LIMIT 5;
-- 9. Which brands focus on budget segment?
SELECT brand, COUNT(*) AS budget_products
FROM products
WHERE price < 20000
GROUP BY brand
ORDER BY budget_products DESC;
-- 10. Which brands have widest price range?
SELECT brand, MAX(price) - MIN(price) AS price_range
FROM products
GROUP BY brand
ORDER BY price_range DESC;