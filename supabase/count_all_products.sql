-- Count total products
SELECT COUNT(*) as total_products FROM public.products;

-- Show ALL products ordered by created_at
SELECT 
  id,
  name,
  slug,
  base_price,
  is_active,
  created_at
FROM public.products
ORDER BY created_at DESC;
