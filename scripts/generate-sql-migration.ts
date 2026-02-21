// Generate SQL migration script from Lovable export
import { readFileSync, writeFileSync } from 'fs';

interface LovableProduct {
  name: string;
  description: string;
  price: number;
  base_price: number;
  stock: number;
  category: string;
  variants: any[];
  images: string[];
  image_url: string;
  slug: string;
  is_active: boolean;
  is_featured: boolean;
}

function generateSQLMigration(filename: string) {
  console.log(`🔄 Leyendo archivo de exportación: ${filename}\n`);

  const exportData = JSON.parse(readFileSync(filename, 'utf-8'));
  const lovableProducts: LovableProduct[] = exportData.products;

  console.log(`📦 Total de productos: ${lovableProducts.length}\n`);

  let sql = `-- MIGRATION SCRIPT: Lovable → Current DB
-- Generated: ${new Date().toISOString()}
-- Source: ${filename}

-- Step 1: Create missing categories
`;

  // Get unique categories
  const uniqueCategories = [...new Set(lovableProducts.map(p => p.category))];
  console.log(`📂 Categorías únicas: ${uniqueCategories.length}`);

  for (const categoryName of uniqueCategories) {
    const slug = categoryName.toLowerCase().replace(/\s+/g, '-').replace(/ñ/g, 'n');
    sql += `
INSERT INTO public.categories (name, slug, description)
VALUES ('${categoryName}', '${slug}', 'Productos de ${categoryName}')
ON CONFLICT (slug) DO NOTHING;
`;
  }

  sql += `\n-- Step 2: Insert products with variants\n`;

  for (const product of lovableProducts) {
    const categorySlug = product.category.toLowerCase().replace(/\s+/g, '-').replace(/ñ/g, 'n');
    
    // Escape single quotes in strings
    const name = product.name.replace(/'/g, "''");
    const description = (product.description || '').replace(/'/g, "''");
    
    sql += `\n-- Product: ${product.name}\n`;
    sql += `DO $$
DECLARE
  v_product_id UUID;
  v_category_id UUID;
BEGIN
  -- Get category ID
  SELECT id INTO v_category_id FROM public.categories WHERE slug = '${categorySlug}';
  
  -- Insert product (skip if exists)
  INSERT INTO public.products (name, description, base_price, slug, category_id, image_url, is_active, is_featured, is_on_sale)
  VALUES (
    '${name}',
    '${description}',
    ${product.base_price},
    '${product.slug}',
    v_category_id,
    '${product.image_url}',
    ${product.is_active},
    ${product.is_featured},
    false
  )
  ON CONFLICT (slug) DO NOTHING
  RETURNING id INTO v_product_id;
  
  -- Only insert variants if product was created
  IF v_product_id IS NOT NULL THEN
`;

    // Add variants
    if (product.variants && Array.isArray(product.variants) && product.variants.length > 0) {
      for (const variant of product.variants) {
        const color = (variant.color || 'Default').replace(/'/g, "''");
        const size = (variant.talle || variant.size || 'Único').replace(/'/g, "''");
        const stock = variant.stock || 0;
        
        sql += `    INSERT INTO public.product_variants (product_id, color, size, stock, price_modifier)
    VALUES (v_product_id, '${color}', '${size}', ${stock}, 0);
`;
      }
    }

    // Add additional images
    if (product.images && product.images.length > 1) {
      for (let i = 1; i < product.images.length; i++) {
        sql += `    INSERT INTO public.product_images (product_id, image_url, sort_order)
    VALUES (v_product_id, '${product.images[i]}', ${i});
`;
      }
    }

    sql += `  END IF;
END $$;
`;
  }

  sql += `\n-- Verification queries
SELECT 
  c.name as category,
  COUNT(p.id) as product_count
FROM public.categories c
LEFT JOIN public.products p ON p.category_id = c.id
GROUP BY c.name
ORDER BY c.name;

SELECT COUNT(*) as total_products FROM public.products;
SELECT COUNT(*) as total_variants FROM public.product_variants;
`;

  const outputFile = `migration-lovable-to-current-${Date.now()}.sql`;
  writeFileSync(outputFile, sql);

  console.log(`\n✅ Script SQL generado: ${outputFile}`);
  console.log(`\n📋 Instrucciones:`);
  console.log(`1. Abre el dashboard de Supabase: https://supabase.com/dashboard`);
  console.log(`2. Ve a tu proyecto → SQL Editor`);
  console.log(`3. Copia y pega el contenido de ${outputFile}`);
  console.log(`4. Ejecuta el script`);
  console.log(`\nEsto creará las categorías faltantes e importará todos los productos con sus variantes.`);
}

const filename = process.argv[2];

if (!filename) {
  console.error('❌ Por favor proporciona el nombre del archivo JSON');
  console.log('Uso: npx tsx scripts/generate-sql-migration.ts <archivo.json>');
  process.exit(1);
}

generateSQLMigration(filename);
