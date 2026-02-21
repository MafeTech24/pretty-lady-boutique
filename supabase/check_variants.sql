-- Check if product_variants table has any data
SELECT 
  pv.id,
  pv.product_id,
  p.name as product_name,
  pv.size,
  pv.color,
  pv.stock,
  pv.price_modifier
FROM product_variants pv
LEFT JOIN products p ON p.id = pv.product_id
LIMIT 20;
