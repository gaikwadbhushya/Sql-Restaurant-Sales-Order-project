SELECT * FROM restaurant_db.order_details;

-- 1 View the order_details table

select * from order_details;

-- 2 what is the date rane of the table

select min(order_date) early_date, max(order_date) post_date from order_details;

-- 3 How many orders were made within this date range?

select count(distinct order_id) date_range from order_details;

-- 4 how many items were made within this range 
select count(*) date_range from order_details;

-- 5  WHich order has most number of item

select order_id , count(item_id) most_item from order_details
group by order_id
order by most_item desc;

-- 6 How many order have more than 12 items

select * from 
(select order_id, count(item_id) as num_items from order_details
group by order_id
having num_items > 12)  num_orders

--




