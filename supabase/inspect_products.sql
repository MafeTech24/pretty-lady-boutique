-- First, let's see what products exist and check if they have variants
SELECT id, name, slug, variants
FROM products
LIMIT 10;
