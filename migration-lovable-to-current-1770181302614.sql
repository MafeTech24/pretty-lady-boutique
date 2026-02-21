-- MIGRATION SCRIPT: Lovable → Current DB
-- Generated: 2026-02-04T05:01:42.613Z
-- Source: lovable-products-export-1770181147327.json

-- Step 1: Create missing categories

INSERT INTO public.categories (name, slug, description)
VALUES ('Conjuntos', 'conjuntos', 'Productos de Conjuntos')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.categories (name, slug, description)
VALUES ('Lencería Sexy', 'lencería-sexy', 'Productos de Lencería Sexy')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.categories (name, slug, description)
VALUES ('Corpiños', 'corpinos', 'Productos de Corpiños')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.categories (name, slug, description)
VALUES ('Bombachas', 'bombachas', 'Productos de Bombachas')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.categories (name, slug, description)
VALUES ('Pijamas', 'pijamas', 'Productos de Pijamas')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.categories (name, slug, description)
VALUES ('Pantalones', 'pantalones', 'Productos de Pantalones')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.categories (name, slug, description)
VALUES ('Vestidos', 'vestidos', 'Productos de Vestidos')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.categories (name, slug, description)
VALUES ('Faldas', 'faldas', 'Productos de Faldas')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.categories (name, slug, description)
VALUES ('Blusas', 'blusas', 'Productos de Blusas')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.categories (name, slug, description)
VALUES ('Sacos', 'sacos', 'Productos de Sacos')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO public.categories (name, slug, description)
VALUES ('Accesorios', 'accesorios', 'Productos de Accesorios')
ON CONFLICT (slug) DO NOTHING;

-- Step 2: Insert products with variants

-- Product: Conjunto Encaje Romántico
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'conjuntos';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Conjunto Encaje Romántico',
    'Hermoso conjunto de encaje con detalles delicados y terminaciones premium',
    8900,
    'conjunto-encaje-romantico',
    v_category_id,
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    true,
    true,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '85', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '90', 15, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '95', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '100', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '85', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '90', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '95', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '100', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '85', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '90', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '95', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '100', 4, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '85', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '90', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '95', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '100', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul', '85', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul', '90', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul', '95', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul', '100', 3, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '85', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '90', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '95', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '100', 6, 0);
  END IF;
END $$;

-- Product: Conjunto Satén Elegante
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'conjuntos';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Conjunto Satén Elegante',
    'Conjunto de satén suave y elegante con acabado premium',
    9500,
    'conjunto-saten-elegante',
    v_category_id,
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    true,
    true,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '85', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '90', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '95', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '100', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '85', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '90', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '95', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '100', 4, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Champagne', '85', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Champagne', '90', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Champagne', '95', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Champagne', '100', 3, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '85', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '90', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '95', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '100', 4, 0);
  END IF;
END $$;

-- Product: Conjunto Algodón Comfort
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'conjuntos';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Conjunto Algodón Comfort',
    'Conjunto cómodo de algodón para uso diario',
    6500,
    'conjunto-algodon-comfort',
    v_category_id,
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '85', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '90', 18, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '95', 15, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '100', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '85', 15, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '90', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '95', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '100', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', '85', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', '90', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', '95', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', '100', 5, 0);
  END IF;
END $$;

-- Product: Body Encaje Blanco
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'lencería-sexy';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Body Encaje Blanco',
    'Body de encaje delicado con escote profundo',
    7900,
    'body-encaje-blanco',
    v_category_id,
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    true,
    true,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '85', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '90', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '95', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '100', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '85', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '90', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '95', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '100', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '85', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '90', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '95', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '100', 3, 0);
  END IF;
END $$;

-- Product: Corpiño Push Up Encaje
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'corpinos';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Corpiño Push Up Encaje',
    'Corpiño con realce y encaje delicado',
    5900,
    'corpino-push-up-encaje',
    v_category_id,
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '85', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '90', 14, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '95', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '100', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '85', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '90', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '95', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '100', 4, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '85', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '90', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '95', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '100', 5, 0);
  END IF;
END $$;

-- Product: Corpiño Deportivo Seamless
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'corpinos';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Corpiño Deportivo Seamless',
    'Corpiño sin costuras ideal para deporte y comodidad',
    4500,
    'corpino-deportivo-seamless',
    v_category_id,
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '85', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '90', 16, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '95', 13, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '100', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '85', 13, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '90', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '95', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '100', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', '85', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', '90', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', '95', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', '100', 4, 0);
  END IF;
END $$;

-- Product: Bralette Encaje Rosa
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'corpinos';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Bralette Encaje Rosa',
    'Bralette de encaje delicado sin aro',
    4900,
    'bralette-encaje-rosa',
    v_category_id,
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    true,
    true,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '85', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '90', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '95', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', '100', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '85', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '90', 13, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '95', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '100', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '85', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '90', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '95', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '100', 4, 0);
  END IF;
END $$;

-- Product: Tanga Encaje Brasilera
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'bombachas';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Tanga Encaje Brasilera',
    'Tanga brasilera de encaje con terminaciones delicadas',
    2900,
    'tanga-encaje-brasilera',
    v_category_id,
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '85', 15, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '90', 20, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '95', 17, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '100', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '85', 17, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '90', 15, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '95', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '100', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '85', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '90', 15, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '95', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rojo', '100', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '85', 14, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '90', 17, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '95', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '100', 9, 0);
  END IF;
END $$;

-- Product: Colaless Microfibra
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'bombachas';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Colaless Microfibra',
    'Colaless de microfibra ultra suave',
    2200,
    'colaless-microfibra',
    v_category_id,
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '85', 20, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '90', 25, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '95', 22, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', '100', 15, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '85', 22, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '90', 20, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '95', 18, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', '100', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '85', 18, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '90', 22, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '95', 16, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Nude', '100', 12, 0);
  END IF;
END $$;

-- Product: Pijama Satén Dos Piezas
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'pijamas';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Pijama Satén Dos Piezas',
    'Pijama de satén elegante con camisa y pantalón',
    12900,
    'pijama-saten-dos-piezas',
    v_category_id,
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    true,
    true,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'S', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'M', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'L', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'XL', 3, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'S', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'M', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'L', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'XL', 3, 0);
  END IF;
END $$;

-- Product: Pantalón Wide Leg Negro
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'pantalones';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Pantalón Wide Leg Negro',
    'Pantalón de pierna ancha con pinzas',
    10900,
    'pantalon-wide-leg-negro',
    v_category_id,
    'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'S', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'M', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'L', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'XL', 5, 0);
  END IF;
END $$;

-- Product: Kimono Seda Rose
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'pijamas';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Kimono Seda Rose',
    'Kimono de seda con terminaciones elegantes',
    8900,
    'kimono-seda-rose',
    v_category_id,
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    true,
    true,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rose', 'S', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rose', 'M', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rose', 'L', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rose', 'XL', 4, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Champagne', 'S', 4, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Champagne', 'M', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Champagne', 'L', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Champagne', 'XL', 3, 0);
  END IF;
END $$;

-- Product: Vestido Floral Verano
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'vestidos';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Vestido Floral Verano',
    'Vestido midi con estampado floral romántico',
    15900,
    'vestido-floral-verano',
    v_category_id,
    'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=800',
    true,
    true,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Floral Rosa', 'S', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Floral Rosa', 'M', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Floral Rosa', 'L', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Floral Rosa', 'XL', 4, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Floral Azul', 'S', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Floral Azul', 'M', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Floral Azul', 'L', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Floral Azul', 'XL', 3, 0);
  END IF;
END $$;

-- Product: Vestido Cocktail Negro
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'vestidos';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Vestido Cocktail Negro',
    'Vestido de cocktail elegante con escote en V',
    18900,
    'vestido-cocktail-negro',
    v_category_id,
    'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=800',
    true,
    true,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 4, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Marino', 'S', 4, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Marino', 'M', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Marino', 'L', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Marino', 'XL', 3, 0);
  END IF;
END $$;

-- Product: Vestido Wrap Rose
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'vestidos';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Vestido Wrap Rose',
    'Vestido cruzado con lazo lateral',
    13900,
    'vestido-wrap-rose',
    v_category_id,
    'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rose', 'S', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rose', 'M', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rose', 'L', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rose', 'XL', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 4, 0);
  END IF;
END $$;

-- Product: Vestido Lencero Rosa
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'vestidos';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Vestido Lencero Rosa',
    'Vestido estilo lencero con tiritas ajustables',
    11900,
    'vestido-lencero-rosa',
    v_category_id,
    'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'S', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'M', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'L', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'XL', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 5, 0);
  END IF;
END $$;

-- Product: Falda Midi Plisada
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'faldas';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Falda Midi Plisada',
    'Falda midi plisada con cintura alta',
    8900,
    'falda-midi-plisada',
    v_category_id,
    'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'S', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'M', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'L', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'XL', 6, 0);
  END IF;
END $$;

-- Product: Falda Lápiz Negra
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'faldas';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Falda Lápiz Negra',
    'Falda lápiz clásica de tiro alto',
    7900,
    'falda-lapiz-negra',
    v_category_id,
    'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', 'S', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', 'M', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', 'L', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Gris', 'XL', 5, 0);
  END IF;
END $$;

-- Product: Falda Línea A Crema
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'faldas';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Falda Línea A Crema',
    'Falda línea A con bolsillos laterales',
    8500,
    'falda-linea-a-crema',
    v_category_id,
    'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Crema', 'S', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Crema', 'M', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Crema', 'L', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Crema', 'XL', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 4, 0);
  END IF;
END $$;

-- Product: Pantalón Palazzo Negro
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'pantalones';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Pantalón Palazzo Negro',
    'Pantalón palazzo de tiro alto con caída fluida',
    11900,
    'pantalon-palazzo-negro',
    v_category_id,
    'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=800',
    true,
    true,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'S', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'M', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'L', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'XL', 4, 0);
  END IF;
END $$;

-- Product: Pantalón Cigarette Crema
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'pantalones';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Pantalón Cigarette Crema',
    'Pantalón cigarette con corte recto',
    9900,
    'pantalon-cigarette-crema',
    v_category_id,
    'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Crema', 'S', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Crema', 'M', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Crema', 'L', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Crema', 'XL', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 5, 0);
  END IF;
END $$;

-- Product: Jean Mom Fit
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'pantalones';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Jean Mom Fit',
    'Jean mom fit de tiro alto con rotura sutil',
    12900,
    'jean-mom-fit',
    v_category_id,
    'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=800',
    true,
    true,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Claro', 'S', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Claro', 'M', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Claro', 'L', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Claro', 'XL', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Oscuro', 'S', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Oscuro', 'M', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Oscuro', 'L', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul Oscuro', 'XL', 6, 0);
  END IF;
END $$;

-- Product: Blusa Elegante Satén
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'blusas';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Blusa Elegante Satén',
    'Blusa de satén con escote en V',
    7900,
    'blusa-elegante-saten',
    v_category_id,
    'https://images.unsplash.com/photo-1564257577-a6e1c2b8e0f7?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'S', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'M', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'L', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'XL', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 6, 0);
  END IF;
END $$;

-- Product: Blusa Mangas Globo
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'blusas';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Blusa Mangas Globo',
    'Blusa romántica con mangas globo',
    6900,
    'blusa-mangas-globo',
    v_category_id,
    'https://images.unsplash.com/photo-1564257577-a6e1c2b8e0f7?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'S', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'M', 13, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'L', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'XL', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'S', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'M', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'L', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rosa', 'XL', 7, 0);
  END IF;
END $$;

-- Product: Blusa Crop Lino
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'blusas';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Blusa Crop Lino',
    'Blusa crop de lino con botones frontales',
    5900,
    'blusa-crop-lino',
    v_category_id,
    'https://images.unsplash.com/photo-1564257577-a6e1c2b8e0f7?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'S', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'M', 14, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'L', 12, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Blanco', 'XL', 9, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'S', 10, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'M', 13, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'L', 11, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'XL', 8, 0);
  END IF;
END $$;

-- Product: Blazer Oversize Lino
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'sacos';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Blazer Oversize Lino',
    'Blazer oversize de lino con solapas',
    16900,
    'blazer-oversize-lino',
    v_category_id,
    'https://images.unsplash.com/photo-1591369822096-ffd140ec948f?w=800',
    true,
    true,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'S', 5, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'M', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'L', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'XL', 4, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'S', 6, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'M', 8, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'L', 7, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Negro', 'XL', 5, 0);
  END IF;
END $$;

-- Product: Collar Perla Dorado
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'accesorios';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Collar Perla Dorado',
    'Collar de perlas con detalles dorados',
    3900,
    'collar-perla-dorado',
    v_category_id,
    'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Dorado', 'Único', 25, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Plateado', 'Único', 20, 0);
  END IF;
END $$;

-- Product: Aros Argolla Dorados
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'accesorios';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Aros Argolla Dorados',
    'Aros de argolla grandes con baño de oro',
    2900,
    'aros-argolla-dorados',
    v_category_id,
    'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Dorado', 'Único', 30, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Plateado', 'Único', 25, 0);
  END IF;
END $$;

-- Product: Pañuelo Seda Rose
DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = 'accesorios';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    'Pañuelo Seda Rose',
    'Pañuelo de seda con estampado elegante',
    3500,
    'panuelo-seda-rose',
    v_category_id,
    'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?w=800',
    true,
    false,
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Rose', 'Único', 22, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Azul', 'Único', 18, 0);
    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, 'Beige', 'Único', 20, 0);
  END IF;
END $$;

-- Verification queries
SELECT 
  c.name as category,
  COUNT(p.id) as product_count
FROM public.categories c
LEFT JOIN public.products p ON p.category_id = c.id
GROUP BY c.name
ORDER BY c.name;

SELECT COUNT(*) as total_products FROM public.products;
SELECT COUNT(*) as total_variants FROM public.product_variants;
