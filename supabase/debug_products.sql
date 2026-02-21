-- First, let's see what we have
SELECT 
  id,
  name,
  slug,
  price,
  base_price,
  is_active,
  category,
  CASE 
    WHEN variants IS NOT NULL THEN jsonb_array_length(variants)
    ELSE 0
  END as num_variants,
  created_at
FROM public.products
ORDER BY created_at DESC;
