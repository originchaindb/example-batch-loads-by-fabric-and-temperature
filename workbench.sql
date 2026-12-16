-- Batch loads by fabric and temperature
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.washing (id TEXT PRIMARY KEY, fabric TEXT, degrees BIGINT, kg BIGINT);

INSERT INTO unishop.washing VALUES ('A', 'Cotton', 40, 3), ('B', 'Cotton', 40, 2), ('C', 'Cotton', 30, 4), ('D', 'Linen', 30, 2);

SELECT fabric, SUM(kg) AS kg_total
FROM unishop.washing
GROUP BY fabric
ORDER BY fabric;

SELECT fabric, degrees, SUM(kg) AS load_kg
FROM unishop.washing
GROUP BY fabric, degrees
ORDER BY fabric, degrees;
