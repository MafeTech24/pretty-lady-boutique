-- Add MORE products to complement the existing ones
-- Run this AFTER running seed_complete_database.sql

DO $$
DECLARE
  cat_conjuntos UUID;
  cat_corpinos UUID;
  cat_bombachas UUID;
  cat_pijamas UUID;
  cat_sexy UUID;
  
  prod_id UUID;
  color_record RECORD;
  size_record RECORD;
BEGIN
  -- Get category IDs
  SELECT id INTO cat_conjuntos FROM public.categories WHERE slug = 'conjuntos';
  SELECT id INTO cat_corpinos FROM public.categories WHERE slug = 'corpinos';
  SELECT id INTO cat_bombachas FROM public.categories WHERE slug = 'bombachas';
  SELECT id INTO cat_pijamas FROM public.categories WHERE slug = 'pijamas';
  SELECT id INTO cat_sexy FROM public.categories WHERE slug = 'lenceria-sexy';

  -- More Conjuntos
  INSERT INTO public.products (category_id, name, slug, description, base_price, is_active, is_featured)
  VALUES 
    (cat_conjuntos, 'Conjunto Brasilera Encaje', 'conjunto-brasilera-encaje', 'Conjunto brasilera con encaje floral', 7900, true, false),
    (cat_conjuntos, 'Conjunto Deportivo Seamless', 'conjunto-deportivo-seamless', 'Conjunto deportivo sin costuras', 8500, true, false),
    (cat_conjuntos, 'Conjunto Microfibra Lisa', 'conjunto-microfibra-lisa', 'Conjunto básico de microfibra', 5900, true, false),
    (cat_conjuntos, 'Conjunto Encaje Francés', 'conjunto-encaje-frances', 'Conjunto de encaje importado', 12900, true, true),
    (cat_conjuntos, 'Conjunto Colaless Satén', 'conjunto-colaless-saten', 'Conjunto colaless en satén brillante', 9900, true, false)
  ON CONFLICT (slug) DO NOTHING;

  -- More Corpiños
  INSERT INTO public.products (category_id, name, slug, description, base_price, is_active, is_featured)
  VALUES 
    (cat_corpinos, 'Corpiño Triangulito Encaje', 'corpino-triangulito-encaje', 'Corpiño triangulito soft', 4900, true, false),
    (cat_corpinos, 'Corpiño Strapless Invisible', 'corpino-strapless-invisible', 'Corpiño sin breteles adhesivo', 7500, true, false),
    (cat_corpinos, 'Corpiño Aro Completo', 'corpino-aro-completo', 'Corpiño con aro para máximo soporte', 6800, true, false),
    (cat_corpinos, 'Corpiño Soft Sin Aro', 'corpino-soft-sin-aro', 'Corpiño suave sin aro', 5200, true, false),
    (cat_corpinos, 'Corpiño Reductor', 'corpino-reductor', 'Corpiño con efecto reductor', 8900, true, true)
  ON CONFLICT (slug) DO NOTHING;

  -- More Bombachas
  INSERT INTO public.products (category_id, name, slug, description, base_price, is_active, is_featured)
  VALUES 
    (cat_bombachas, 'Bombacha Culotte Alta', 'bombacha-culotte-alta', 'Bombacha culotte tiro alto', 3200, true, false),
    (cat_bombachas, 'Tanga Invisible Laser', 'tanga-invisible-laser', 'Tanga sin costuras corte laser', 2800, true, false),
    (cat_bombachas, 'Bombacha Brasilera Encaje', 'bombacha-brasilera-encaje', 'Brasilera con encaje en la espalda', 3500, true, false),
    (cat_bombachas, 'Colaless Microfibra', 'colaless-microfibra', 'Colaless básica de microfibra', 2200, true, false),
    (cat_bombachas, 'Bombacha Tiro Alto Control', 'bombacha-tiro-alto-control', 'Bombacha modeladora tiro alto', 4200, true, false)
  ON CONFLICT (slug) DO NOTHING;

  -- More Pijamas
  INSERT INTO public.products (category_id, name, slug, description, base_price, is_active, is_featured)
  VALUES 
    (cat_pijamas, 'Pijama Algodón Estampado', 'pijama-algodon-estampado', 'Pijama de algodón con estampado', 9900, true, false),
    (cat_pijamas, 'Camisón Corto Encaje', 'camison-corto-encaje', 'Camisón corto con detalles de encaje', 7500, true, false),
    (cat_pijamas, 'Bata Satén Larga', 'bata-saten-larga', 'Bata larga de satén elegante', 14900, true, true),
    (cat_pijamas, 'Pijama Short Verano', 'pijama-short-verano', 'Pijama corto para verano', 8200, true, false),
    (cat_pijamas, 'Camisón Maternal', 'camison-maternal', 'Camisón especial para lactancia', 11500, true, false)
  ON CONFLICT (slug) DO NOTHING;

  -- More Lencería Sexy
  INSERT INTO public.products (category_id, name, slug, description, base_price, is_active, is_featured)
  VALUES 
    (cat_sexy, 'Babydoll Transparente', 'babydoll-transparente', 'Babydoll con tul transparente', 10900, true, false),
    (cat_sexy, 'Conjunto Liguero Encaje', 'conjunto-liguero-encaje', 'Conjunto con liguero y medias', 15900, true, true),
    (cat_sexy, 'Body Colaless Encaje', 'body-colaless-encaje', 'Body colaless de encaje', 8900, true, false),
    (cat_sexy, 'Conjunto Arnés', 'conjunto-arnes', 'Conjunto estilo arnés sensual', 13900, true, false),
    (cat_sexy, 'Kimono Satén Corto', 'kimono-saten-corto', 'Kimono corto de satén', 9500, true, false)
  ON CONFLICT (slug) DO NOTHING;

  -- Create temp tables for variants
  CREATE TEMP TABLE temp_colors (color TEXT, color_hex TEXT);
  INSERT INTO temp_colors VALUES
    ('Negro', '#000000'),
    ('Blanco', '#FFFFFF'),
    ('Rojo', '#DC143C'),
    ('Rosa', '#FFB6C1'),
    ('Azul', '#4169E1'),
    ('Nude', '#E8B89A');

  CREATE TEMP TABLE temp_sizes (size TEXT);
  INSERT INTO temp_sizes VALUES ('85'), ('90'), ('95'), ('100');

  -- Add variants for all NEW products (those without variants)
  FOR prod_id IN 
    SELECT p.id 
    FROM public.products p
    WHERE NOT EXISTS (
      SELECT 1 FROM public.product_variants pv WHERE pv.product_id = p.id
    )
  LOOP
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
          prod_id,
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

-- Verify all products
SELECT 
  c.name as category,
  p.name as product,
  p.base_price,
  COUNT(pv.id) as variants,
  SUM(pv.stock) as total_stock
FROM public.products p
LEFT JOIN public.categories c ON p.category_id = c.id
LEFT JOIN public.product_variants pv ON p.id = pv.product_id
GROUP BY c.name, p.id, p.name, p.base_price
ORDER BY c.name, p.name;
