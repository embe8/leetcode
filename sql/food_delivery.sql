# Return the percentage of immediate deliveries within the first orders of customers
  
SELECT round(AVG(order_date = customer_pref_delivery_date) * 100, 2) as immediate_percentage
FROM Delivery
where (customer_id, order_date) in (select distinct(customer_id, min(order_date)
from delivery
group by customer_id))

# alternate with row_number in case of tied first order (same order dates)
