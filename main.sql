SELECT 
    p.prod_name,
    cat.cat_name,
    p.stock_quantity AS Current_Stock,
    CASE 
        WHEN p.stock_quantity = 0 THEN 'EMERGENCY: Out of Stock'
        WHEN p.stock_quantity < 10 THEN 'CRITICAL: Reorder Immediately'
        WHEN p.stock_quantity BETWEEN 10 AND 30 THEN 'WARNING: Low Stock'
        ELSE 'STABLE: Healthy Stock'
    END AS Stock_Status,
    p.price * p.stock_quantity AS Capital_Locked_In_Stock,
    (SELECT COUNT(*) FROM OrderDetails WHERE prod_id = p.prod_id) AS Popularity_Score,
    CASE 
        WHEN (SELECT COUNT(*) FROM OrderDetails WHERE prod_id = p.prod_id) > 10 THEN 'High Demand'
        ELSE 'Standard Demand'
    END AS Market_Demand
FROM Products p
INNER JOIN Categories cat ON p.cat_id = cat.cat_id
ORDER BY p.stock_quantity ASC, Popularity_Score DESC;
