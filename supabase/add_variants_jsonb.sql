-- Add realistic variants with multiple colors for lingerie products
-- Colors: Negro, Blanco, Rojo, Rosa, Azul, Nude/Beige

UPDATE products
SET variants = '[
  {"color": "negro", "talle": "85", "stock": 10},
  {"color": "negro", "talle": "90", "stock": 15},
  {"color": "negro", "talle": "95", "stock": 12},
  {"color": "negro", "talle": "100", "stock": 8},
  {"color": "blanco", "talle": "85", "stock": 12},
  {"color": "blanco", "talle": "90", "stock": 10},
  {"color": "blanco", "talle": "95", "stock": 8},
  {"color": "blanco", "talle": "100", "stock": 5},
  {"color": "rojo", "talle": "85", "stock": 8},
  {"color": "rojo", "talle": "90", "stock": 10},
  {"color": "rojo", "talle": "95", "stock": 6},
  {"color": "rojo", "talle": "100", "stock": 4},
  {"color": "rosa", "talle": "85", "stock": 9},
  {"color": "rosa", "talle": "90", "stock": 11},
  {"color": "rosa", "talle": "95", "stock": 7},
  {"color": "rosa", "talle": "100", "stock": 5},
  {"color": "azul", "talle": "85", "stock": 7},
  {"color": "azul", "talle": "90", "stock": 9},
  {"color": "azul", "talle": "95", "stock": 6},
  {"color": "azul", "talle": "100", "stock": 3},
  {"color": "nude", "talle": "85", "stock": 10},
  {"color": "nude", "talle": "90", "stock": 12},
  {"color": "nude", "talle": "95", "stock": 8},
  {"color": "nude", "talle": "100", "stock": 6}
]'::jsonb
WHERE variants IS NULL OR variants = '[]'::jsonb OR variants = 'null'::jsonb;

-- Verify the update
SELECT id, name, jsonb_array_length(variants) as variant_count
FROM products
WHERE variants IS NOT NULL
LIMIT 10;
