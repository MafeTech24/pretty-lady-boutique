-- Check ALL products in database
SELECT 
  id,
  name,
  category,
  price,
  stock,
  created_at,
  CASE 
    WHEN variants IS NOT NULL THEN jsonb_array_length(variants)
    ELSE 0
  END as num_variants
FROM public.products
ORDER BY created_at DESC;
