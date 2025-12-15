USE global_superstore_db;
GO

CREATE OR ALTER VIEW vw_global_superstore AS
SELECT
    o.order_id,
    o.order_date,
    o.ship_date,
    o.ship_mode,
    o.customer_id,
    o.customer_name,
    o.segment,
    o.city,
    o.state,
    o.country,
    o.region,
    o.market,
    o.product_id,
    o.category,
    o.sub_category,
    o.product_name,
    o.sales,
    o.quantity,
    o.discount,
    o.profit,
    p.person AS region_manager,
    CASE
        WHEN r.returned = 'Yes' THEN 1
        ELSE 0
    END AS is_returned
FROM dbo.orders o
LEFT JOIN dbo.people p
    ON o.region = p.region
LEFT JOIN dbo.returns r
    ON o.order_id = r.order_id;
GO

SELECT COUNT(*) FROM vw_global_superstore;
SELECT TOP 10 * FROM vw_global_superstore;

SELECT COUNT(*) AS total_rows FROM vw_global_superstore;
SELECT TOP 10 * FROM vw_global_superstore;
