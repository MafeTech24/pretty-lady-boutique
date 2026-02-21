-- COMPLETE ELEGANT CATALOG FOR PRETTY LADY BOUTIQUE
-- Delete all existing products first
DELETE FROM public.products;

-- Insert complete catalog with all categories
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
  -- ========== LENCERÍA / CONJUNTOS ==========
  (
    'Conjunto Encaje Romántico', 
    'Hermoso conjunto de encaje con detalles delicados y terminaciones premium', 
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
    'Conjunto de satén suave y elegante con acabado premium', 
    9500,
    9500,
    80, 
    'Conjuntos',
    '[{"color": "Negro", "talle": "85", "stock": 8}, {"color": "Negro", "talle": "90", "stock": 12}, {"color": "Negro", "talle": "95", "stock": 10}, {"color": "Negro", "talle": "100", "stock": 6}, {"color": "Blanco", "talle": "85", "stock": 10}, {"color": "Blanco", "talle": "90", "stock": 8}, {"color": "Blanco", "talle": "95", "stock": 6}, {"color": "Blanco", "talle": "100", "stock": 4}, {"color": "Champagne", "talle": "85", "stock": 6}, {"color": "Champagne", "talle": "90", "stock": 8}, {"color": "Champagne", "talle": "95", "stock": 5}, {"color": "Champagne", "talle": "100", "stock": 3}, {"color": "Rosa", "talle": "85", "stock": 7}, {"color": "Rosa", "talle": "90", "stock": 9}, {"color": "Rosa", "talle": "95", "stock": 6}, {"color": "Rosa", "talle": "100", "stock": 4}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'conjunto-saten-elegante',
    true,
    true
  ),
  (
    'Conjunto Algodón Comfort', 
    'Conjunto cómodo de algodón para uso diario', 
    6500,
    6500,
    120, 
    'Conjuntos',
    '[{"color": "Negro", "talle": "85", "stock": 12}, {"color": "Negro", "talle": "90", "stock": 18}, {"color": "Negro", "talle": "95", "stock": 15}, {"color": "Negro", "talle": "100", "stock": 10}, {"color": "Blanco", "talle": "85", "stock": 15}, {"color": "Blanco", "talle": "90", "stock": 12}, {"color": "Blanco", "talle": "95", "stock": 10}, {"color": "Blanco", "talle": "100", "stock": 6}, {"color": "Gris", "talle": "85", "stock": 10}, {"color": "Gris", "talle": "90", "stock": 12}, {"color": "Gris", "talle": "95", "stock": 8}, {"color": "Gris", "talle": "100", "stock": 5}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'conjunto-algodon-comfort',
    true,
    false
  ),
  (
    'Body Encaje Blanco', 
    'Body de encaje delicado con escote profundo', 
    7900,
    7900,
    60, 
    'Lencería Sexy',
    '[{"color": "Blanco", "talle": "85", "stock": 8}, {"color": "Blanco", "talle": "90", "stock": 10}, {"color": "Blanco", "talle": "95", "stock": 7}, {"color": "Blanco", "talle": "100", "stock": 5}, {"color": "Negro", "talle": "85", "stock": 10}, {"color": "Negro", "talle": "90", "stock": 12}, {"color": "Negro", "talle": "95", "stock": 9}, {"color": "Negro", "talle": "100", "stock": 6}, {"color": "Rojo", "talle": "85", "stock": 6}, {"color": "Rojo", "talle": "90", "stock": 8}, {"color": "Rojo", "talle": "95", "stock": 5}, {"color": "Rojo", "talle": "100", "stock": 3}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'body-encaje-blanco',
    true,
    true
  ),
  
  -- ========== CORPIÑOS ==========
  (
    'Corpiño Push Up Encaje', 
    'Corpiño con realce y encaje delicado', 
    5900,
    5900,
    90, 
    'Corpiños',
    '[{"color": "Negro", "talle": "85", "stock": 10}, {"color": "Negro", "talle": "90", "stock": 14}, {"color": "Negro", "talle": "95", "stock": 11}, {"color": "Negro", "talle": "100", "stock": 7}, {"color": "Blanco", "talle": "85", "stock": 11}, {"color": "Blanco", "talle": "90", "stock": 9}, {"color": "Blanco", "talle": "95", "stock": 7}, {"color": "Blanco", "talle": "100", "stock": 4}, {"color": "Nude", "talle": "85", "stock": 9}, {"color": "Nude", "talle": "90", "stock": 11}, {"color": "Nude", "talle": "95", "stock": 7}, {"color": "Nude", "talle": "100", "stock": 5}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'corpino-push-up-encaje',
    true,
    false
  ),
  (
    'Corpiño Deportivo Seamless', 
    'Corpiño sin costuras ideal para deporte y comodidad', 
    4500,
    4500,
    100, 
    'Corpiños',
    '[{"color": "Negro", "talle": "85", "stock": 12}, {"color": "Negro", "talle": "90", "stock": 16}, {"color": "Negro", "talle": "95", "stock": 13}, {"color": "Negro", "talle": "100", "stock": 9}, {"color": "Blanco", "talle": "85", "stock": 13}, {"color": "Blanco", "talle": "90", "stock": 11}, {"color": "Blanco", "talle": "95", "stock": 9}, {"color": "Blanco", "talle": "100", "stock": 6}, {"color": "Gris", "talle": "85", "stock": 8}, {"color": "Gris", "talle": "90", "stock": 10}, {"color": "Gris", "talle": "95", "stock": 7}, {"color": "Gris", "talle": "100", "stock": 4}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'corpino-deportivo-seamless',
    true,
    false
  ),
  (
    'Bralette Encaje Rosa', 
    'Bralette de encaje delicado sin aro', 
    4900,
    4900,
    75, 
    'Corpiños',
    '[{"color": "Rosa", "talle": "85", "stock": 9}, {"color": "Rosa", "talle": "90", "stock": 12}, {"color": "Rosa", "talle": "95", "stock": 8}, {"color": "Rosa", "talle": "100", "stock": 5}, {"color": "Negro", "talle": "85", "stock": 10}, {"color": "Negro", "talle": "90", "stock": 13}, {"color": "Negro", "talle": "95", "stock": 9}, {"color": "Negro", "talle": "100", "stock": 6}, {"color": "Blanco", "talle": "85", "stock": 8}, {"color": "Blanco", "talle": "90", "stock": 10}, {"color": "Blanco", "talle": "95", "stock": 7}, {"color": "Blanco", "talle": "100", "stock": 4}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'bralette-encaje-rosa',
    true,
    true
  ),
  
  -- ========== BOMBACHAS ==========
  (
    'Tanga Encaje Brasilera', 
    'Tanga brasilera de encaje con terminaciones delicadas', 
    2900,
    2900,
    150, 
    'Bombachas',
    '[{"color": "Negro", "talle": "85", "stock": 15}, {"color": "Negro", "talle": "90", "stock": 20}, {"color": "Negro", "talle": "95", "stock": 17}, {"color": "Negro", "talle": "100", "stock": 12}, {"color": "Blanco", "talle": "85", "stock": 17}, {"color": "Blanco", "talle": "90", "stock": 15}, {"color": "Blanco", "talle": "95", "stock": 12}, {"color": "Blanco", "talle": "100", "stock": 8}, {"color": "Rojo", "talle": "85", "stock": 12}, {"color": "Rojo", "talle": "90", "stock": 15}, {"color": "Rojo", "talle": "95", "stock": 10}, {"color": "Rojo", "talle": "100", "stock": 7}, {"color": "Nude", "talle": "85", "stock": 14}, {"color": "Nude", "talle": "90", "stock": 17}, {"color": "Nude", "talle": "95", "stock": 12}, {"color": "Nude", "talle": "100", "stock": 9}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'tanga-encaje-brasilera',
    true,
    false
  ),
  (
    'Colaless Microfibra', 
    'Colaless de microfibra ultra suave', 
    2200,
    2200,
    180, 
    'Bombachas',
    '[{"color": "Negro", "talle": "85", "stock": 20}, {"color": "Negro", "talle": "90", "stock": 25}, {"color": "Negro", "talle": "95", "stock": 22}, {"color": "Negro", "talle": "100", "stock": 15}, {"color": "Blanco", "talle": "85", "stock": 22}, {"color": "Blanco", "talle": "90", "stock": 20}, {"color": "Blanco", "talle": "95", "stock": 18}, {"color": "Blanco", "talle": "100", "stock": 12}, {"color": "Nude", "talle": "85", "stock": 18}, {"color": "Nude", "talle": "90", "stock": 22}, {"color": "Nude", "talle": "95", "stock": 16}, {"color": "Nude", "talle": "100", "stock": 12}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'colaless-microfibra',
    true,
    false
  ),
  
  -- ========== PIJAMAS ==========
  (
    'Pijama Satén Dos Piezas', 
    'Pijama de satén elegante con camisa y pantalón', 
    12900,
    12900,
    60, 
    'Pijamas',
    '[{"color": "Negro", "talle": "S", "stock": 6}, {"color": "Negro", "talle": "M", "stock": 9}, {"color": "Negro", "talle": "L", "stock": 7}, {"color": "Negro", "talle": "XL", "stock": 5}, {"color": "Blanco", "talle": "S", "stock": 7}, {"color": "Blanco", "talle": "M", "stock": 6}, {"color": "Blanco", "talle": "L", "stock": 5}, {"color": "Blanco", "talle": "XL", "stock": 3}, {"color": "Rosa", "talle": "S", "stock": 6}, {"color": "Rosa", "talle": "M", "stock": 7}, {"color": "Rosa", "talle": "L", "stock": 5}, {"color": "Rosa", "talle": "XL", "stock": 3}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'pijama-saten-dos-piezas',
    true,
    true
  ),
  (
    'Kimono Seda Rose', 
    'Kimono de seda con terminaciones elegantes', 
    8900,
    8900,
    45, 
    'Pijamas',
    '[{"color": "Rose", "talle": "S", "stock": 5}, {"color": "Rose", "talle": "M", "stock": 7}, {"color": "Rose", "talle": "L", "stock": 6}, {"color": "Rose", "talle": "XL", "stock": 4}, {"color": "Negro", "talle": "S", "stock": 6}, {"color": "Negro", "talle": "M", "stock": 8}, {"color": "Negro", "talle": "L", "stock": 7}, {"color": "Negro", "talle": "XL", "stock": 5}, {"color": "Champagne", "talle": "S", "stock": 4}, {"color": "Champagne", "talle": "M", "stock": 6}, {"color": "Champagne", "talle": "L", "stock": 5}, {"color": "Champagne", "talle": "XL", "stock": 3}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800'],
    'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=800',
    'kimono-seda-rose',
    true,
    true
  ),
  
  -- ========== VESTIDOS ==========
  (
    'Vestido Floral Verano', 
    'Vestido midi con estampado floral romántico', 
    15900,
    15900,
    50, 
    'Vestidos',
    '[{"color": "Floral Rosa", "talle": "S", "stock": 6}, {"color": "Floral Rosa", "talle": "M", "stock": 8}, {"color": "Floral Rosa", "talle": "L", "stock": 7}, {"color": "Floral Rosa", "talle": "XL", "stock": 4}, {"color": "Floral Azul", "talle": "S", "stock": 5}, {"color": "Floral Azul", "talle": "M", "stock": 7}, {"color": "Floral Azul", "talle": "L", "stock": 6}, {"color": "Floral Azul", "talle": "XL", "stock": 3}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=800'],
    'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=800',
    'vestido-floral-verano',
    true,
    true
  ),
  (
    'Vestido Cocktail Negro', 
    'Vestido de cocktail elegante con escote en V', 
    18900,
    18900,
    40, 
    'Vestidos',
    '[{"color": "Negro", "talle": "S", "stock": 5}, {"color": "Negro", "talle": "M", "stock": 7}, {"color": "Negro", "talle": "L", "stock": 6}, {"color": "Negro", "talle": "XL", "stock": 4}, {"color": "Azul Marino", "talle": "S", "stock": 4}, {"color": "Azul Marino", "talle": "M", "stock": 6}, {"color": "Azul Marino", "talle": "L", "stock": 5}, {"color": "Azul Marino", "talle": "XL", "stock": 3}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=800'],
    'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=800',
    'vestido-cocktail-negro',
    true,
    true
  ),
  (
    'Vestido Wrap Rose', 
    'Vestido cruzado con lazo lateral', 
    13900,
    13900,
    55, 
    'Vestidos',
    '[{"color": "Rose", "talle": "S", "stock": 7}, {"color": "Rose", "talle": "M", "stock": 9}, {"color": "Rose", "talle": "L", "stock": 8}, {"color": "Rose", "talle": "XL", "stock": 5}, {"color": "Negro", "talle": "S", "stock": 6}, {"color": "Negro", "talle": "M", "stock": 8}, {"color": "Negro", "talle": "L", "stock": 7}, {"color": "Negro", "talle": "XL", "stock": 4}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=800'],
    'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=800',
    'vestido-wrap-rose',
    true,
    false
  ),
  (
    'Vestido Lencero Rosa', 
    'Vestido estilo lencero con tiritas ajustables', 
    11900,
    11900,
    60, 
    'Vestidos',
    '[{"color": "Rosa", "talle": "S", "stock": 8}, {"color": "Rosa", "talle": "M", "stock": 10}, {"color": "Rosa", "talle": "L", "stock": 9}, {"color": "Rosa", "talle": "XL", "stock": 6}, {"color": "Negro", "talle": "S", "stock": 7}, {"color": "Negro", "talle": "M", "stock": 9}, {"color": "Negro", "talle": "L", "stock": 8}, {"color": "Negro", "talle": "XL", "stock": 5}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=800'],
    'https://images.unsplash.com/photo-1566174053879-31528523f8ae?w=800',
    'vestido-lencero-rosa',
    true,
    false
  ),
  
  -- ========== FALDAS ==========
  (
    'Falda Midi Plisada', 
    'Falda midi plisada con cintura alta', 
    8900,
    8900,
    70, 
    'Faldas',
    '[{"color": "Negro", "talle": "S", "stock": 9}, {"color": "Negro", "talle": "M", "stock": 12}, {"color": "Negro", "talle": "L", "stock": 10}, {"color": "Negro", "talle": "XL", "stock": 7}, {"color": "Beige", "talle": "S", "stock": 8}, {"color": "Beige", "talle": "M", "stock": 10}, {"color": "Beige", "talle": "L", "stock": 9}, {"color": "Beige", "talle": "XL", "stock": 6}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=800'],
    'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=800',
    'falda-midi-plisada',
    true,
    false
  ),
  (
    'Falda Lápiz Negra', 
    'Falda lápiz clásica de tiro alto', 
    7900,
    7900,
    65, 
    'Faldas',
    '[{"color": "Negro", "talle": "S", "stock": 8}, {"color": "Negro", "talle": "M", "stock": 11}, {"color": "Negro", "talle": "L", "stock": 9}, {"color": "Negro", "talle": "XL", "stock": 6}, {"color": "Gris", "talle": "S", "stock": 7}, {"color": "Gris", "talle": "M", "stock": 9}, {"color": "Gris", "talle": "L", "stock": 8}, {"color": "Gris", "talle": "XL", "stock": 5}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=800'],
    'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=800',
    'falda-lapiz-negra',
    true,
    false
  ),
  (
    'Falda Línea A Crema', 
    'Falda línea A con bolsillos laterales', 
    8500,
    8500,
    60, 
    'Faldas',
    '[{"color": "Crema", "talle": "S", "stock": 7}, {"color": "Crema", "talle": "M", "stock": 10}, {"color": "Crema", "talle": "L", "stock": 8}, {"color": "Crema", "talle": "XL", "stock": 5}, {"color": "Negro", "talle": "S", "stock": 6}, {"color": "Negro", "talle": "M", "stock": 8}, {"color": "Negro", "talle": "L", "stock": 7}, {"color": "Negro", "talle": "XL", "stock": 4}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=800'],
    'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=800',
    'falda-linea-a-crema',
    true,
    false
  ),
  
  -- ========== PANTALONES ==========
  (
    'Pantalón Palazzo Negro', 
    'Pantalón palazzo de tiro alto con caída fluida', 
    11900,
    11900,
    55, 
    'Pantalones',
    '[{"color": "Negro", "talle": "S", "stock": 7}, {"color": "Negro", "talle": "M", "stock": 9}, {"color": "Negro", "talle": "L", "stock": 8}, {"color": "Negro", "talle": "XL", "stock": 5}, {"color": "Blanco", "talle": "S", "stock": 6}, {"color": "Blanco", "talle": "M", "stock": 8}, {"color": "Blanco", "talle": "L", "stock": 7}, {"color": "Blanco", "talle": "XL", "stock": 4}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=800'],
    'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=800',
    'pantalon-palazzo-negro',
    true,
    true
  ),
  (
    'Pantalón Wide Leg Negro', 
    'Pantalón de pierna ancha con pinzas', 
    10900,
    10900,
    60, 
    'Pantalones',
    '[{"color": "Negro", "talle": "S", "stock": 8}, {"color": "Negro", "talle": "M", "stock": 10}, {"color": "Negro", "talle": "L", "stock": 9}, {"color": "Negro", "talle": "XL", "stock": 6}, {"color": "Beige", "talle": "S", "stock": 7}, {"color": "Beige", "talle": "M", "stock": 9}, {"color": "Beige", "talle": "L", "stock": 8}, {"color": "Beige", "talle": "XL", "stock": 5}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=800'],
    'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=800',
    'pantalon-wide-leg-negro',
    true,
    false
  ),
  (
    'Pantalón Cigarette Crema', 
    'Pantalón cigarette con corte recto', 
    9900,
    9900,
    65, 
    'Pantalones',
    '[{"color": "Crema", "talle": "S", "stock": 8}, {"color": "Crema", "talle": "M", "stock": 11}, {"color": "Crema", "talle": "L", "stock": 9}, {"color": "Crema", "talle": "XL", "stock": 6}, {"color": "Negro", "talle": "S", "stock": 7}, {"color": "Negro", "talle": "M", "stock": 10}, {"color": "Negro", "talle": "L", "stock": 8}, {"color": "Negro", "talle": "XL", "stock": 5}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=800'],
    'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=800',
    'pantalon-cigarette-crema',
    true,
    false
  ),
  (
    'Jean Mom Fit', 
    'Jean mom fit de tiro alto con rotura sutil', 
    12900,
    12900,
    70, 
    'Pantalones',
    '[{"color": "Azul Claro", "talle": "S", "stock": 9}, {"color": "Azul Claro", "talle": "M", "stock": 12}, {"color": "Azul Claro", "talle": "L", "stock": 10}, {"color": "Azul Claro", "talle": "XL", "stock": 7}, {"color": "Azul Oscuro", "talle": "S", "stock": 8}, {"color": "Azul Oscuro", "talle": "M", "stock": 11}, {"color": "Azul Oscuro", "talle": "L", "stock": 9}, {"color": "Azul Oscuro", "talle": "XL", "stock": 6}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=800'],
    'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=800',
    'jean-mom-fit',
    true,
    true
  ),
  
  -- ========== BLUSAS ==========
  (
    'Blusa Elegante Satén', 
    'Blusa de satén con escote en V', 
    7900,
    7900,
    75, 
    'Blusas',
    '[{"color": "Blanco", "talle": "S", "stock": 9}, {"color": "Blanco", "talle": "M", "stock": 12}, {"color": "Blanco", "talle": "L", "stock": 10}, {"color": "Blanco", "talle": "XL", "stock": 7}, {"color": "Negro", "talle": "S", "stock": 8}, {"color": "Negro", "talle": "M", "stock": 11}, {"color": "Negro", "talle": "L", "stock": 9}, {"color": "Negro", "talle": "XL", "stock": 6}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1564257577-a6e1c2b8e0f7?w=800'],
    'https://images.unsplash.com/photo-1564257577-a6e1c2b8e0f7?w=800',
    'blusa-elegante-saten',
    true,
    false
  ),
  (
    'Blusa Mangas Globo', 
    'Blusa romántica con mangas globo', 
    6900,
    6900,
    80, 
    'Blusas',
    '[{"color": "Blanco", "talle": "S", "stock": 10}, {"color": "Blanco", "talle": "M", "stock": 13}, {"color": "Blanco", "talle": "L", "stock": 11}, {"color": "Blanco", "talle": "XL", "stock": 8}, {"color": "Rosa", "talle": "S", "stock": 9}, {"color": "Rosa", "talle": "M", "stock": 12}, {"color": "Rosa", "talle": "L", "stock": 10}, {"color": "Rosa", "talle": "XL", "stock": 7}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1564257577-a6e1c2b8e0f7?w=800'],
    'https://images.unsplash.com/photo-1564257577-a6e1c2b8e0f7?w=800',
    'blusa-mangas-globo',
    true,
    false
  ),
  (
    'Blusa Crop Lino', 
    'Blusa crop de lino con botones frontales', 
    5900,
    5900,
    85, 
    'Blusas',
    '[{"color": "Blanco", "talle": "S", "stock": 11}, {"color": "Blanco", "talle": "M", "stock": 14}, {"color": "Blanco", "talle": "L", "stock": 12}, {"color": "Blanco", "talle": "XL", "stock": 9}, {"color": "Beige", "talle": "S", "stock": 10}, {"color": "Beige", "talle": "M", "stock": 13}, {"color": "Beige", "talle": "L", "stock": 11}, {"color": "Beige", "talle": "XL", "stock": 8}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1564257577-a6e1c2b8e0f7?w=800'],
    'https://images.unsplash.com/photo-1564257577-a6e1c2b8e0f7?w=800',
    'blusa-crop-lino',
    true,
    false
  ),
  
  -- ========== BLAZERS / SACOS ==========
  (
    'Blazer Oversize Lino', 
    'Blazer oversize de lino con solapas', 
    16900,
    16900,
    40, 
    'Sacos',
    '[{"color": "Beige", "talle": "S", "stock": 5}, {"color": "Beige", "talle": "M", "stock": 7}, {"color": "Beige", "talle": "L", "stock": 6}, {"color": "Beige", "talle": "XL", "stock": 4}, {"color": "Negro", "talle": "S", "stock": 6}, {"color": "Negro", "talle": "M", "stock": 8}, {"color": "Negro", "talle": "L", "stock": 7}, {"color": "Negro", "talle": "XL", "stock": 5}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1591369822096-ffd140ec948f?w=800'],
    'https://images.unsplash.com/photo-1591369822096-ffd140ec948f?w=800',
    'blazer-oversize-lino',
    true,
    true
  ),
  
  -- ========== ACCESORIOS ==========
  (
    'Collar Perla Dorado', 
    'Collar de perlas con detalles dorados', 
    3900,
    3900,
    100, 
    'Accesorios',
    '[{"color": "Dorado", "talle": "Único", "stock": 25}, {"color": "Plateado", "talle": "Único", "stock": 20}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=800'],
    'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=800',
    'collar-perla-dorado',
    true,
    false
  ),
  (
    'Aros Argolla Dorados', 
    'Aros de argolla grandes con baño de oro', 
    2900,
    2900,
    120, 
    'Accesorios',
    '[{"color": "Dorado", "talle": "Único", "stock": 30}, {"color": "Plateado", "talle": "Único", "stock": 25}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=800'],
    'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=800',
    'aros-argolla-dorados',
    true,
    false
  ),
  (
    'Pañuelo Seda Rose', 
    'Pañuelo de seda con estampado elegante', 
    3500,
    3500,
    90, 
    'Accesorios',
    '[{"color": "Rose", "talle": "Único", "stock": 22}, {"color": "Azul", "talle": "Único", "stock": 18}, {"color": "Beige", "talle": "Único", "stock": 20}]'::jsonb,
    ARRAY['https://images.unsplash.com/photo-1601924994987-69e26d50dc26?w=800'],
    'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?w=800',
    'panuelo-seda-rose',
    true,
    false
  );

-- Verify the complete catalog
SELECT 
  category,
  COUNT(*) as productos_por_categoria,
  SUM(stock) as stock_total
FROM public.products
WHERE is_active = true
GROUP BY category
ORDER BY category;

-- Show all products
SELECT 
  id,
  name,
  category,
  base_price,
  slug,
  is_featured,
  jsonb_array_length(variants) as num_variants,
  stock
FROM public.products
ORDER BY category, name;
