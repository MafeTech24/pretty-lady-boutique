// Script to import products from JSON export to current Supabase DB
import { createClient } from '@supabase/supabase-js';
import { readFileSync } from 'fs';
import { Database } from '../src/integrations/supabase/types';

// Current DB credentials (from .env)
const CURRENT_URL = 'https://hlqoqlupytunwzewmkik.supabase.co';
const CURRENT_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ';

const currentSupabase = createClient<Database>(CURRENT_URL, CURRENT_KEY);

async function importProducts(filename: string) {
  console.log(`🔄 Leyendo archivo de exportación: ${filename}\n`);

  // Read JSON export
  const exportData = JSON.parse(readFileSync(filename, 'utf-8'));
  const products = exportData.products;

  console.log(`📦 Total de productos a importar: ${products.length}\n`);

  // Check existing products in current DB
  const { data: existingProducts, error: checkError } = await currentSupabase
    .from('products')
    .select('slug, name');

  if (checkError) {
    console.error('❌ Error al verificar productos existentes:', checkError);
    process.exit(1);
  }

  const existingSlugs = new Set(existingProducts?.map(p => p.slug) || []);
  console.log(`📊 Productos existentes en BD actual: ${existingSlugs.size}\n`);

  // Prepare products for import (remove id, created_at, updated_at)
  const productsToImport = products.map((p: any) => {
    const { id, created_at, updated_at, ...productData } = p;
    return productData;
  });

  // Filter out duplicates by slug
  const newProducts = productsToImport.filter((p: any) => !existingSlugs.has(p.slug));
  const duplicates = productsToImport.length - newProducts.length;

  console.log(`✨ Productos nuevos a importar: ${newProducts.length}`);
  console.log(`⚠️  Productos duplicados (se omitirán): ${duplicates}\n`);

  if (newProducts.length === 0) {
    console.log('✅ No hay productos nuevos para importar');
    return;
  }

  // Import in batches of 50
  const batchSize = 50;
  let imported = 0;

  for (let i = 0; i < newProducts.length; i += batchSize) {
    const batch = newProducts.slice(i, i + batchSize);
    
    const { error: insertError } = await currentSupabase
      .from('products')
      .insert(batch);

    if (insertError) {
      console.error(`❌ Error al importar batch ${i / batchSize + 1}:`, insertError);
      continue;
    }

    imported += batch.length;
    console.log(`✅ Importados ${imported}/${newProducts.length} productos...`);
  }

  console.log(`\n🎉 Importación completada!`);
  console.log(`   Total importado: ${imported} productos`);
  console.log(`   Duplicados omitidos: ${duplicates} productos`);

  // Verify final count
  const { count: finalCount } = await currentSupabase
    .from('products')
    .select('*', { count: 'exact', head: true });

  console.log(`\n📊 Total de productos en BD actual: ${finalCount}`);
}

// Get filename from command line argument
const filename = process.argv[2];

if (!filename) {
  console.error('❌ Por favor proporciona el nombre del archivo JSON de exportación');
  console.log('Uso: npx tsx scripts/import-to-current.ts <archivo.json>');
  process.exit(1);
}

importProducts(filename);
