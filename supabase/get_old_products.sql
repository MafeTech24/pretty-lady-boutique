-- Get ALL products from the OLD database (hlqoqlupytunwzewmkik)
-- Run this in the OLD Supabase project to get the product data

SELECT 
  name,
  description,
  base_price,
  category,
  image_url,
  slug,
  is_active,
  is_featured,
  stock
FROM public.products
WHERE is_active = true
ORDER BY category, name;
