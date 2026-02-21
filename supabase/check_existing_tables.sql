-- Step 1: Run the full migration to create all tables
-- This creates: categories, products, product_variants, cart_items, orders, etc.

-- First, let's check if tables exist
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
  AND table_type = 'BASE TABLE'
ORDER BY table_name;
