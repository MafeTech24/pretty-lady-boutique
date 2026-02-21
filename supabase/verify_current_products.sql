-- Check ALL products in the database
SELECT 
  id,
  name,
  slug,
  base_price,
  is_active,
  category,
  created_at
FROM public.products
ORDER BY created_at DESC;
