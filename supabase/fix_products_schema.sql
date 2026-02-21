-- Add missing columns to products table
ALTER TABLE public.products 
ADD COLUMN IF NOT EXISTS base_price NUMERIC(10,2),
ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT true,
ADD COLUMN IF NOT EXISTS is_featured BOOLEAN DEFAULT false,
ADD COLUMN IF NOT EXISTS image_url TEXT,
ADD COLUMN IF NOT EXISTS slug TEXT;

-- Update existing products to populate new fields
UPDATE public.products
SET 
  base_price = price,
  is_active = true,
  is_featured = false,
  image_url = CASE 
    WHEN images IS NOT NULL AND array_length(images, 1) > 0 
    THEN images[1] 
    ELSE NULL 
  END,
  slug = LOWER(REPLACE(REPLACE(name, ' ', '-'), 'ñ', 'n'))
WHERE base_price IS NULL;

-- Add unique constraint to slug (after populating)
-- First, handle any potential duplicates
UPDATE public.products p1
SET slug = p1.slug || '-' || p1.id::text
WHERE EXISTS (
  SELECT 1 FROM public.products p2 
  WHERE p2.slug = p1.slug AND p2.id < p1.id
);

-- Now add the unique constraint
ALTER TABLE public.products
ADD CONSTRAINT products_slug_unique UNIQUE (slug);

-- Verify the changes
SELECT 
  id,
  name,
  slug,
  price,
  base_price,
  is_active,
  category,
  jsonb_array_length(variants) as num_variants
FROM public.products
ORDER BY created_at DESC
LIMIT 10;
