-- Delete OLD products (those without proper variants)
-- This will clean up the old Lovable demo products
DELETE FROM public.products 
WHERE variants IS NULL 
   OR jsonb_array_length(variants) = 0
   OR created_at < NOW() - INTERVAL '1 hour';

-- Verify remaining products
SELECT 
  id,
  name,
  category,
  price,
  jsonb_array_length(variants) as num_variants,
  created_at
FROM public.products
ORDER BY created_at DESC;
