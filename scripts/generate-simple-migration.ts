// Generate SIMPLE SQL migration (same schema, direct copy)
import { readFileSync, writeFileSync } from 'fs';

interface LovableProduct {
  name: string;
  description: string;
  price: number;
  base_price: number;
  stock: number;
  category: string;
  variants: any;
  images: string[];
  image_url: string;
  slug: string;
  is_active: boolean;
  is_featured: boolean;
}

function generateSimpleSQLMigration(filename: string) {
  console.log(`🔄 Leyendo archivo de exportación: ${filename}\n`);

  const exportData = JSON.parse(readFileSync(filename, 'utf-8'));
  const lovableProducts: LovableProduct[] = exportData.products;

  console.log(`📦 Total de productos: ${lovableProducts.length}\n`);

  let sql = `-- SIMPLE MIGRATION: Direct copy (same schema)
-- Generated: ${new Date().toISOString()}
-- Source: ${filename}

-- Insert products directly (skip duplicates by slug)
INSERT INTO public.products (
  name, description, price, base_price, stock, category,
  variants, images, image_url, slug, is_active, is_featured
)
VALUES
`;

  const values: string[] = [];

  for (const product of lovableProducts) {
    // Escape single quotes
    const name = product.name.replace(/'/g, "''");
    const description = (product.description || '').replace(/'/g, "''");
    const variantsJson = JSON.stringify(product.variants).replace(/'/g, "''");
    const imagesArray = `ARRAY[${product.images.map(img => `'${img}'`).join(', ')}]`;

    values.push(`  (
    '${name}',
    '${description}',
    ${product.price},
    ${product.base_price},
    ${product.stock},
    '${product.category}',
    '${variantsJson}'::jsonb,
    ${imagesArray},
    '${product.image_url}',
    '${product.slug}',
    ${product.is_active},
    ${product.is_featured}
  )`);
  }

  sql += values.join(',\n');
  sql += `\nON CONFLICT (slug) DO NOTHING;\n\n`;

  sql += `-- Verification queries
SELECT 
  category,
  COUNT(*) as product_count,
  SUM(stock) as total_stock
FROM public.products
GROUP BY category
ORDER BY category;

SELECT COUNT(*) as total_products FROM public.products;
`;

  const outputFile = `FINAL_MIGRATION_${Date.now()}.sql`;
  writeFileSync(outputFile, sql);

  console.log(`\n✅ Script SQL generado: ${outputFile}`);
  console.log(`\n📋 Este script insertará ${lovableProducts.length} productos directamente.`);
  console.log(`\nEjecútalo en el SQL Editor de Supabase.`);
}

const filename = process.argv[2];

if (!filename) {
  console.error('❌ Por favor proporciona el nombre del archivo JSON');
  console.log('Uso: npx tsx scripts/generate-simple-migration.ts <archivo.json>');
  process.exit(1);
}

generateSimpleSQLMigration(filename);
