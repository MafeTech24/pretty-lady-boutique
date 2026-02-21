-- ============================================
-- MIGRATION SCRIPT: Create Categories + Import Products
-- Execute this in Supabase SQL Editor
-- ============================================

-- Step 1: Create categories table if it doesn't exist
CREATE TABLE IF NOT EXISTS public.categories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  slug TEXT NOT NULL UNIQUE,
  description TEXT,
  image_url TEXT,
  parent_id UUID REFERENCES public.categories(id) ON DELETE SET NULL,
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Step 2: Add is_on_sale column to products if missing
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns 
    WHERE table_schema = 'public' 
    AND table_name = 'products' 
    AND column_name = 'is_on_sale'
  ) THEN
    ALTER TABLE public.products ADD COLUMN is_on_sale BOOLEAN DEFAULT false;
  END IF;
END $$;

-- Step 3: Insert categories (will skip if already exist)
INSERT INTO public.categories (name, slug, description)
VALUES 
  ('Conjuntos', 'conjuntos', 'Productos de Conjuntos'),
  ('Lencería Sexy', 'lenceria-sexy', 'Productos de Lencería Sexy'),
  ('Corpiños', 'corpinos', 'Productos de Corpiños'),
  ('Bombachas', 'bombachas', 'Productos de Bombachas'),
  ('Pijamas', 'pijamas', 'Productos de Pijamas'),
  ('Pantalones', 'pantalones', 'Productos de Pantalones'),
  ('Vestidos', 'vestidos', 'Productos de Vestidos'),
  ('Faldas', 'faldas', 'Productos de Faldas'),
  ('Blusas', 'blusas', 'Productos de Blusas'),
  ('Sacos', 'sacos', 'Productos de Sacos'),
  ('Accesorios', 'accesorios', 'Productos de Accesorios')
ON CONFLICT (slug) DO NOTHING;

-- Step 4: Verify categories were created
SELECT 'Categories created:' as status, COUNT(*) as count FROM public.categories;

-- ============================================
-- Now you can run the product migration script!
-- Copy and paste migration-lovable-to-current-1770181302614.sql
-- ============================================
