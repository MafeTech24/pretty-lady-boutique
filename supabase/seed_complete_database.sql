-- Seed script for Pretty Lady Boutique
-- This will create categories, products, and variants

-- 1. Insert Categories
INSERT INTO public.categories (name, slug, description, sort_order) VALUES
('Conjuntos', 'conjuntos', 'Conjuntos de lencería completos', 1),
('Corpiños', 'corpinos', 'Corpiños y sostenes', 2),
('Bombachas', 'bombachas', 'Bombachas y tangas', 3),
('Pijamas', 'pijamas', 'Pijamas y ropa de dormir', 4),
('Lencería Sexy', 'lenceria-sexy', 'Lencería sensual y sexy', 5)
ON CONFLICT (slug) DO NOTHING;

-- 2. Insert Sample Products
-- Get category IDs first
DO $$
DECLARE
  cat_conjuntos UUID;
  cat_corpinos UUID;
  cat_bombachas UUID;
  cat_pijamas UUID;
  cat_sexy UUID;
  
  prod_id UUID;
BEGIN
  -- Get category IDs
  SELECT id INTO cat_conjuntos FROM public.categories WHERE slug = 'conjuntos';
  SELECT id INTO cat_corpinos FROM public.categories WHERE slug = 'corpinos';
  SELECT id INTO cat_bombachas FROM public.categories WHERE slug = 'bombachas';
  SELECT id INTO cat_pijamas FROM public.categories WHERE slug = 'pijamas';
  SELECT id INTO cat_sexy FROM public.categories WHERE slug = 'lenceria-sexy';

  -- Insert Products for Conjuntos
  INSERT INTO public.products (category_id, name, slug, description, base_price, is_active, is_featured)
  VALUES 
    (cat_conjuntos, 'Conjunto Encaje Romántico', 'conjunto-encaje-romantico', 'Hermoso conjunto de encaje con detalles delicados', 8900, true, true),
    (cat_conjuntos, 'Conjunto Satén Elegante', 'conjunto-saten-elegante', 'Conjunto de satén suave y elegante', 9500, true, false),
    (cat_conjuntos, 'Conjunto Algodón Comfort', 'conjunto-algodon-comfort', 'Conjunto cómodo de algodón para uso diario', 6500, true, false)
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO prod_id;

  -- Insert Products for Corpiños
  INSERT INTO public.products (category_id, name, slug, description, base_price, is_active, is_featured)
  VALUES 
    (cat_corpinos, 'Corpiño Push Up Encaje', 'corpino-push-up-encaje', 'Corpiño con realce y encaje delicado', 5900, true, true),
    (cat_corpinos, 'Corpiño Deportivo Seamless', 'corpino-deportivo-seamless', 'Corpiño sin costuras ideal para deporte', 4500, true, false),
    (cat_corpinos, 'Corpiño Balconette Satén', 'corpino-balconette-saten', 'Corpiño estilo balconette en satén', 6200, true, false)
  ON CONFLICT (slug) DO NOTHING;

  -- Insert Products for Bombachas
  INSERT INTO public.products (category_id, name, slug, description, base_price, is_active, is_featured)
  VALUES 
    (cat_bombachas, 'Tanga Encaje Brasilera', 'tanga-encaje-brasilera', 'Tanga brasilera de encaje', 2900, true, false),
    (cat_bombachas, 'Bombacha Colaless Microfibra', 'bombacha-colaless-microfibra', 'Bombacha colaless en microfibra suave', 2500, true, false),
    (cat_bombachas, 'Bombacha Clásica Algodón', 'bombacha-clasica-algodon', 'Bombacha clásica de algodón', 1900, true, false)
  ON CONFLICT (slug) DO NOTHING;

  -- Insert Products for Pijamas
  INSERT INTO public.products (category_id, name, slug, description, base_price, is_active, is_featured)
  VALUES 
    (cat_pijamas, 'Pijama Satén Dos Piezas', 'pijama-saten-dos-piezas', 'Pijama de satén elegante', 12900, true, true),
    (cat_pijamas, 'Camisón Encaje Romántico', 'camison-encaje-romantico', 'Camisón con detalles de encaje', 8500, true, false)
  ON CONFLICT (slug) DO NOTHING;

  -- Insert Products for Lencería Sexy
  INSERT INTO public.products (category_id, name, slug, description, base_price, is_active, is_featured)
  VALUES 
    (cat_sexy, 'Conjunto Teddy Encaje', 'conjunto-teddy-encaje', 'Teddy de encaje sensual', 11900, true, true),
    (cat_sexy, 'Body Transparente', 'body-transparente', 'Body transparente con detalles', 9900, true, false)
  ON CONFLICT (slug) DO NOTHING;

END $$;

-- 3. Insert Variants for ALL products
-- This will add sizes 85, 90, 95, 100 in colors Negro, Blanco, Rojo, Rosa, Azul, Nude
DO $$
DECLARE
  product_record RECORD;
  color_record RECORD;
  size_record RECORD;
BEGIN
  -- Define colors
  CREATE TEMP TABLE temp_colors (color TEXT, color_hex TEXT);
  INSERT INTO temp_colors VALUES
    ('Negro', '#000000'),
    ('Blanco', '#FFFFFF'),
    ('Rojo', '#DC143C'),
    ('Rosa', '#FFB6C1'),
    ('Azul', '#4169E1'),
    ('Nude', '#E8B89A');

  -- Define sizes
  CREATE TEMP TABLE temp_sizes (size TEXT);
  INSERT INTO temp_sizes VALUES ('85'), ('90'), ('95'), ('100');

  -- For each product, create variants
  FOR product_record IN SELECT id FROM public.products LOOP
    FOR color_record IN SELECT * FROM temp_colors LOOP
      FOR size_record IN SELECT * FROM temp_sizes LOOP
        INSERT INTO public.product_variants (
          product_id, 
          size, 
          color, 
          color_hex, 
          stock, 
          price_modifier
        )
        VALUES (
          product_record.id,
          size_record.size,
          color_record.color,
          color_record.color_hex,
          FLOOR(RANDOM() * 15 + 5)::INTEGER, -- Random stock between 5-20
          0
        )
        ON CONFLICT (product_id, size, color) DO NOTHING;
      END LOOP;
    END LOOP;
  END LOOP;

  DROP TABLE temp_colors;
  DROP TABLE temp_sizes;
END $$;

-- 4. Verify the data
SELECT 
  p.name,
  COUNT(pv.id) as variant_count,
  SUM(pv.stock) as total_stock
FROM public.products p
LEFT JOIN public.product_variants pv ON p.id = pv.product_id
GROUP BY p.id, p.name
ORDER BY p.name;
