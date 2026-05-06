SELECT 
    hotel_id, 
    COUNT(*) AS completed_bookings,
    AVG(total_price) AS average_revenue
FROM 
    Bookings
WHERE 
    status = 'COMPLETED'
GROUP BY 
    hotel_id
HAVING 
    completed_bookings >= 50 
    AND average_revenue > 3000000;