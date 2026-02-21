-- Delete ONLY the old products (those created before the new ones)
-- Keep only the 8 newest products
DELETE FROM public.products
WHERE created_at < (
  SELECT MIN(created_at) 
  FROM (
    SELECT created_at 
    FROM public.products 
    ORDER BY created_at DESC 
    LIMIT 8
  ) newest
);

-- Verify remaining products
SELECT 
  id,
  name,
  slug,
  base_price,
  is_active,
  jsonb_array_length(variants) as num_variants,
  created_at
FROM public.products
ORDER BY created_at DESC;
