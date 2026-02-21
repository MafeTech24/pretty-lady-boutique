-- Delete ALL existing products to start fresh
TRUNCATE TABLE public.products CASCADE;

-- Now insert products with the CORRECT schema
INSERT INTO public.products (
  name, 
  description, 
  price, 
  base_price,
  stock, 
  category, 
  variants, 
  images,
  image_url,
  slug,
  is_active,
  is_featured
)
VALUES 
  -- Conjuntos
  (
    'Conjunto Encaje Romántico', 
    'Hermoso conjunto de encaje con detalles delicados', 
    8900,
    8900,
    100, 
    'Conjuntos', 
    '[{"color": "Negro", "talle": "85", "stock": 10}, {"color": "Negro", "talle": "90", "stock": 15}, {"color": "Negro", "talle": "95", "stock": 12}, {"color": "Negro", "talle": "100", "stock": 8}, {"color": "Blanco", "talle": "85", "stock": 12}, {"color": "Blanco", "talle": "90", "stock": 10}, {"color": "Blanco", "talle": "95", "stock": 8}, {"color": "Blanco", "talle": "100", "stock": 5}, {"color": "Rojo", "talle": "85", "stock": 8}, {"color": "Rojo", "talle": "90", "stock": 10}, {"color": "Rojo", "talle": "95", "stock": 6}, {"color": "Rojo", "talle": "100", "stock": 4}, {"color": "Rosa", "talle": "85", "stock": 9}, {"color": "Rosa", "talle": "90", "stock": 11}, {"color": "Rosa", "talle": "95", "stock": 7}, {"color": "Rosa", "talle": "100", "stock": 5}, {"color": "Azul", "talle": "85", "stock": 7}, {"color": "Azul", "talle": "90", "stock": 9}, {"color": "Azul", "talle": "95", "stock": 6}, {"color": "Azul", "talle": "100", "stock": 3}, {"color": "Nude", "talle": "85", "stock": 10}, {"color": "Nude", "talle": "90", "stock": 12}, {"color": "Nude", "talle": "95", "stock": 8}, {"color": "Nude", "talle": "100", "stock": 6}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'conjunto-encaje-romantico',
    true,
    true
  ),
  (
    'Conjunto Satén Elegante', 
    'Conjunto de satén suave y elegante', 
    9500,
    9500,
    80, 
    'Conjuntos',
    '[{"color": "Negro", "talle": "85", "stock": 8}, {"color": "Negro", "talle": "90", "stock": 12}, {"color": "Negro", "talle": "95", "stock": 10}, {"color": "Negro", "talle": "100", "stock": 6}, {"color": "Blanco", "talle": "85", "stock": 10}, {"color": "Blanco", "talle": "90", "stock": 8}, {"color": "Blanco", "talle": "95", "stock": 6}, {"color": "Blanco", "talle": "100", "stock": 4}, {"color": "Rojo", "talle": "85", "stock": 6}, {"color": "Rojo", "talle": "90", "stock": 8}, {"color": "Rojo", "talle": "95", "stock": 5}, {"color": "Rojo", "talle": "100", "stock": 3}, {"color": "Rosa", "talle": "85", "stock": 7}, {"color": "Rosa", "talle": "90", "stock": 9}, {"color": "Rosa", "talle": "95", "stock": 6}, {"color": "Rosa", "talle": "100", "stock": 4}, {"color": "Azul", "talle": "85", "stock": 5}, {"color": "Azul", "talle": "90", "stock": 7}, {"color": "Azul", "talle": "95", "stock": 5}, {"color": "Azul", "talle": "100", "stock": 2}, {"color": "Nude", "talle": "85", "stock": 8}, {"color": "Nude", "talle": "90", "stock": 10}, {"color": "Nude", "talle": "95", "stock": 7}, {"color": "Nude", "talle": "100", "stock": 5}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'conjunto-saten-elegante',
    true,
    false
  ),
  (
    'Conjunto Algodón Comfort', 
    'Conjunto cómodo de algodón para uso diario', 
    6500,
    6500,
    120, 
    'Conjuntos',
    '[{"color": "Negro", "talle": "85", "stock": 12}, {"color": "Negro", "talle": "90", "stock": 18}, {"color": "Negro", "talle": "95", "stock": 15}, {"color": "Negro", "talle": "100", "stock": 10}, {"color": "Blanco", "talle": "85", "stock": 15}, {"color": "Blanco", "talle": "90", "stock": 12}, {"color": "Blanco", "talle": "95", "stock": 10}, {"color": "Blanco", "talle": "100", "stock": 6}, {"color": "Rojo", "talle": "85", "stock": 10}, {"color": "Rojo", "talle": "90", "stock": 12}, {"color": "Rojo", "talle": "95", "stock": 8}, {"color": "Rojo", "talle": "100", "stock": 5}, {"color": "Rosa", "talle": "85", "stock": 11}, {"color": "Rosa", "talle": "90", "stock": 13}, {"color": "Rosa", "talle": "95", "stock": 9}, {"color": "Rosa", "talle": "100", "stock": 6}, {"color": "Azul", "talle": "85", "stock": 9}, {"color": "Azul", "talle": "90", "stock": 11}, {"color": "Azul", "talle": "95", "stock": 8}, {"color": "Azul", "talle": "100", "stock": 4}, {"color": "Nude", "talle": "85", "stock": 12}, {"color": "Nude", "talle": "90", "stock": 14}, {"color": "Nude", "talle": "95", "stock": 10}, {"color": "Nude", "talle": "100", "stock": 7}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'conjunto-algodon-comfort',
    true,
    false
  ),
  -- Corpiños
  (
    'Corpiño Push Up Encaje', 
    'Corpiño con realce y encaje delicado', 
    5900,
    5900,
    90, 
    'Corpiños',
    '[{"color": "Negro", "talle": "85", "stock": 10}, {"color": "Negro", "talle": "90", "stock": 14}, {"color": "Negro", "talle": "95", "stock": 11}, {"color": "Negro", "talle": "100", "stock": 7}, {"color": "Blanco", "talle": "85", "stock": 11}, {"color": "Blanco", "talle": "90", "stock": 9}, {"color": "Blanco", "talle": "95", "stock": 7}, {"color": "Blanco", "talle": "100", "stock": 4}, {"color": "Rojo", "talle": "85", "stock": 7}, {"color": "Rojo", "talle": "90", "stock": 9}, {"color": "Rojo", "talle": "95", "stock": 5}, {"color": "Rojo", "talle": "100", "stock": 3}, {"color": "Rosa", "talle": "85", "stock": 8}, {"color": "Rosa", "talle": "90", "stock": 10}, {"color": "Rosa", "talle": "95", "stock": 6}, {"color": "Rosa", "talle": "100", "stock": 4}, {"color": "Azul", "talle": "85", "stock": 6}, {"color": "Azul", "talle": "90", "stock": 8}, {"color": "Azul", "talle": "95", "stock": 5}, {"color": "Azul", "talle": "100", "stock": 2}, {"color": "Nude", "talle": "85", "stock": 9}, {"color": "Nude", "talle": "90", "stock": 11}, {"color": "Nude", "talle": "95", "stock": 7}, {"color": "Nude", "talle": "100", "stock": 5}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'corpino-push-up-encaje',
    true,
    true
  ),
  (
    'Corpiño Deportivo Seamless', 
    'Corpiño sin costuras ideal para deporte', 
    4500,
    4500,
    100, 
    'Corpiños',
    '[{"color": "Negro", "talle": "85", "stock": 12}, {"color": "Negro", "talle": "90", "stock": 16}, {"color": "Negro", "talle": "95", "stock": 13}, {"color": "Negro", "talle": "100", "stock": 9}, {"color": "Blanco", "talle": "85", "stock": 13}, {"color": "Blanco", "talle": "90", "stock": 11}, {"color": "Blanco", "talle": "95", "stock": 9}, {"color": "Blanco", "talle": "100", "stock": 6}, {"color": "Rojo", "talle": "85", "stock": 9}, {"color": "Rojo", "talle": "90", "stock": 11}, {"color": "Rojo", "talle": "95", "stock": 7}, {"color": "Rojo", "talle": "100", "stock": 5}, {"color": "Rosa", "talle": "85", "stock": 10}, {"color": "Rosa", "talle": "90", "stock": 12}, {"color": "Rosa", "talle": "95", "stock": 8}, {"color": "Rosa", "talle": "100", "stock": 6}, {"color": "Azul", "talle": "85", "stock": 8}, {"color": "Azul", "talle": "90", "stock": 10}, {"color": "Azul", "talle": "95", "stock": 7}, {"color": "Azul", "talle": "100", "stock": 4}, {"color": "Nude", "talle": "85", "stock": 11}, {"color": "Nude", "talle": "90", "stock": 13}, {"color": "Nude", "talle": "95", "stock": 9}, {"color": "Nude", "talle": "100", "stock": 7}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'corpino-deportivo-seamless',
    true,
    false
  ),
  -- Bombachas
  (
    'Tanga Encaje Brasilera', 
    'Tanga brasilera de encaje', 
    2900,
    2900,
    150, 
    'Bombachas',
    '[{"color": "Negro", "talle": "85", "stock": 15}, {"color": "Negro", "talle": "90", "stock": 20}, {"color": "Negro", "talle": "95", "stock": 17}, {"color": "Negro", "talle": "100", "stock": 12}, {"color": "Blanco", "talle": "85", "stock": 17}, {"color": "Blanco", "talle": "90", "stock": 15}, {"color": "Blanco", "talle": "95", "stock": 12}, {"color": "Blanco", "talle": "100", "stock": 8}, {"color": "Rojo", "talle": "85", "stock": 12}, {"color": "Rojo", "talle": "90", "stock": 15}, {"color": "Rojo", "talle": "95", "stock": 10}, {"color": "Rojo", "talle": "100", "stock": 7}, {"color": "Rosa", "talle": "85", "stock": 13}, {"color": "Rosa", "talle": "90", "stock": 16}, {"color": "Rosa", "talle": "95", "stock": 11}, {"color": "Rosa", "talle": "100", "stock": 8}, {"color": "Azul", "talle": "85", "stock": 11}, {"color": "Azul", "talle": "90", "stock": 13}, {"color": "Azul", "talle": "95", "stock": 9}, {"color": "Azul", "talle": "100", "stock": 6}, {"color": "Nude", "talle": "85", "stock": 14}, {"color": "Nude", "talle": "90", "stock": 17}, {"color": "Nude", "talle": "95", "stock": 12}, {"color": "Nude", "talle": "100", "stock": 9}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'tanga-encaje-brasilera',
    true,
    false
  ),
  -- Pijamas
  (
    'Pijama Satén Dos Piezas', 
    'Pijama de satén elegante', 
    12900,
    12900,
    60, 
    'Pijamas',
    '[{"color": "Negro", "talle": "85", "stock": 6}, {"color": "Negro", "talle": "90", "stock": 9}, {"color": "Negro", "talle": "95", "stock": 7}, {"color": "Negro", "talle": "100", "stock": 5}, {"color": "Blanco", "talle": "85", "stock": 7}, {"color": "Blanco", "talle": "90", "stock": 6}, {"color": "Blanco", "talle": "95", "stock": 5}, {"color": "Blanco", "talle": "100", "stock": 3}, {"color": "Rojo", "talle": "85", "stock": 5}, {"color": "Rojo", "talle": "90", "stock": 6}, {"color": "Rojo", "talle": "95", "stock": 4}, {"color": "Rojo", "talle": "100", "stock": 2}, {"color": "Rosa", "talle": "85", "stock": 6}, {"color": "Rosa", "talle": "90", "stock": 7}, {"color": "Rosa", "talle": "95", "stock": 5}, {"color": "Rosa", "talle": "100", "stock": 3}, {"color": "Azul", "talle": "85", "stock": 4}, {"color": "Azul", "talle": "90", "stock": 5}, {"color": "Azul", "talle": "95", "stock": 4}, {"color": "Azul", "talle": "100", "stock": 2}, {"color": "Nude", "talle": "85", "stock": 6}, {"color": "Nude", "talle": "90", "stock": 8}, {"color": "Nude", "talle": "95", "stock": 5}, {"color": "Nude", "talle": "100", "stock": 4}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'pijama-saten-dos-piezas',
    true,
    true
  ),
  -- Lencería Sexy
  (
    'Conjunto Teddy Encaje', 
    'Teddy de encaje sensual', 
    11900,
    11900,
    70, 
    'Lencería Sexy',
    '[{"color": "Negro", "talle": "85", "stock": 7}, {"color": "Negro", "talle": "90", "stock": 10}, {"color": "Negro", "talle": "95", "stock": 8}, {"color": "Negro", "talle": "100", "stock": 6}, {"color": "Blanco", "talle": "85", "stock": 8}, {"color": "Blanco", "talle": "90", "stock": 7}, {"color": "Blanco", "talle": "95", "stock": 6}, {"color": "Blanco", "talle": "100", "stock": 4}, {"color": "Rojo", "talle": "85", "stock": 6}, {"color": "Rojo", "talle": "90", "stock": 7}, {"color": "Rojo", "talle": "95", "stock": 5}, {"color": "Rojo", "talle": "100", "stock": 3}, {"color": "Rosa", "talle": "85", "stock": 7}, {"color": "Rosa", "talle": "90", "stock": 8}, {"color": "Rosa", "talle": "95", "stock": 6}, {"color": "Rosa", "talle": "100", "stock": 4}, {"color": "Azul", "talle": "85", "stock": 5}, {"color": "Azul", "talle": "90", "stock": 6}, {"color": "Azul", "talle": "95", "stock": 5}, {"color": "Azul", "talle": "100", "stock": 3}, {"color": "Nude", "talle": "85", "stock": 7}, {"color": "Nude", "talle": "90", "stock": 9}, {"color": "Nude", "talle": "95", "stock": 6}, {"color": "Nude", "talle": "100", "stock": 5}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'conjunto-teddy-encaje',
    true,
    true
  );

-- Verify the data
SELECT 
  id,
  name,
  slug,
  base_price,
  is_active,
  category,
  jsonb_array_length(variants) as num_variants,
  stock
FROM public.products
ORDER BY category, name;
