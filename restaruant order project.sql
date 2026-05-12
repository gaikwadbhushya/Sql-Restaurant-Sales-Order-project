-- Combine the menu_items and order_details tables into a single table.
select * from order_details od
join menu_items mi
on mi.menu_item_id = od.item_id; 

-- What were the least and most ordered items? What categories were they in?
select item_name, count(order_details_id) as most_order_item from order_details od
left join menu_items mi
on mi.menu_item_id = od.item_id
group by item_name
order by most_order_item desc;


select item_name, count(order_details_id) as least_order_item from order_details od
left join menu_items mi
on mi.menu_item_id = od.item_id
group by item_name
order by  least_order_item asc;


-- What were the top 5 orders that spent the most money?

select  od.order_id, sum(price) as top_5 from order_details od
left join menu_items mi
on mi.menu_item_id = od.item_id
group by order_id
order by top_5 desc limit 5;

-- View the details of the highest spend order. What insights can you gather from the results?

select category, count(item_id) from menu_items mi
left join order_details od
on od.item_id = mi.menu_item_id
WHERE order_id = 440
GROUP BY category;

-- View the details of the top 5 highest spend orders. What insights can you gather from the results?

SELECT order_id, category, count(item_id) top_spend from menu_items mi
left join order_details od
on od.item_id = mi.menu_item_id
where order_id in (440,2076,1957,330,2675)
group by order_id, category

