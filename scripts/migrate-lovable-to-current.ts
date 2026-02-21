// Advanced migration script: Lovable DB → Current DB
// Handles schema transformation: denormalized → normalized
import { createClient } from '@supabase/supabase-js';
import { readFileSync } from 'fs';
import { Database } from '../src/integrations/supabase/types';

// Current DB credentials
const CURRENT_URL = 'https://hlqoqlupytunwzewmkik.supabase.co';
const CURRENT_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ';

const currentSupabase = createClient<Database>(CURRENT_URL, CURRENT_KEY);

interface LovableProduct {
  name: string;
  description: string;
  price: number;
  base_price: number;
  stock: number;
  category: string; // String in Lovable
  variants: any; // JSONB in Lovable
  images: string[];
  image_url: string;
  slug: string;
  is_active: boolean;
  is_featured: boolean;
}

async function migrateProducts(filename: string) {
  console.log(`🔄 Leyendo archivo de exportación: ${filename}\n`);

  const exportData = JSON.parse(readFileSync(filename, 'utf-8'));
  const lovableProducts: LovableProduct[] = exportData.products;

  console.log(`📦 Total de productos a migrar: ${lovableProducts.length}\n`);

  // Step 1: Get or create categories
  console.log('📂 Paso 1: Procesando categorías...');
  const categoryMap = new Map<string, string>(); // category name → category_id

  const uniqueCategories = [...new Set(lovableProducts.map(p => p.category))];
  console.log(`   Categorías únicas encontradas: ${uniqueCategories.length}`);

  for (const categoryName of uniqueCategories) {
    // Check if category exists
    const { data: existing } = await currentSupabase
      .from('categories')
      .select('id, name')
      .eq('slug', categoryName.toLowerCase().replace(/\s+/g, '-'))
      .single();

    if (existing) {
      categoryMap.set(categoryName, existing.id);
      console.log(`   ✓ Categoría existente: ${categoryName}`);
    } else {
      // Create new category
      const { data: newCategory, error } = await currentSupabase
        .from('categories')
        .insert({
          name: categoryName,
          slug: categoryName.toLowerCase().replace(/\s+/g, '-'),
          description: `Productos de ${categoryName}`
        })
        .select('id')
        .single();

      if (error) {
        console.error(`   ❌ Error creando categoría ${categoryName}:`, error);
        continue;
      }

      categoryMap.set(categoryName, newCategory!.id);
      console.log(`   ✨ Categoría creada: ${categoryName}`);
    }
  }

  // Step 2: Check existing products
  console.log('\n📊 Paso 2: Verificando productos existentes...');
  const { data: existingProducts } = await currentSupabase
    .from('products')
    .select('slug, name, id');

  const existingSlugs = new Set(existingProducts?.map(p => p.slug) || []);
  console.log(`   Productos existentes en BD: ${existingSlugs.size}`);

  // Step 3: Migrate products
  console.log('\n🚀 Paso 3: Migrando productos...');
  let imported = 0;
  let skipped = 0;
  let variantsCreated = 0;

  for (const lovableProduct of lovableProducts) {
    // Skip duplicates
    if (existingSlugs.has(lovableProduct.slug)) {
      skipped++;
      continue;
    }

    // Insert product (normalized schema)
    const { data: newProduct, error: productError } = await currentSupabase
      .from('products')
      .insert({
        name: lovableProduct.name,
        description: lovableProduct.description,
        base_price: lovableProduct.base_price,
        slug: lovableProduct.slug,
        category_id: categoryMap.get(lovableProduct.category) || null,
        image_url: lovableProduct.image_url,
        is_active: lovableProduct.is_active,
        is_featured: lovableProduct.is_featured,
        is_on_sale: false
      })
      .select('id')
      .single();

    if (productError) {
      console.error(`   ❌ Error importando ${lovableProduct.name}:`, productError);
      continue;
    }

    imported++;
    console.log(`   ✓ ${imported}. ${lovableProduct.name}`);

    // Insert variants (if exists)
    if (lovableProduct.variants && Array.isArray(lovableProduct.variants)) {
      for (const variant of lovableProduct.variants) {
        const { error: variantError } = await currentSupabase
          .from('product_variants')
          .insert({
            product_id: newProduct!.id,
            color: variant.color || 'Default',
            size: variant.talle || variant.size || 'Único',
            stock: variant.stock || 0,
            color_hex: null,
            price_modifier: 0
          });

        if (!variantError) {
          variantsCreated++;
        }
      }
    }

    // Insert product images (if multiple)
    if (lovableProduct.images && lovableProduct.images.length > 1) {
      for (let i = 1; i < lovableProduct.images.length; i++) {
        await currentSupabase
          .from('product_images')
          .insert({
            product_id: newProduct!.id,
            image_url: lovableProduct.images[i],
            sort_order: i
          });
      }
    }
  }

  console.log(`\n🎉 Migración completada!`);
  console.log(`   ✨ Productos importados: ${imported}`);
  console.log(`   ⚠️  Productos duplicados (omitidos): ${skipped}`);
  console.log(`   🎨 Variantes creadas: ${variantsCreated}`);
  console.log(`   📂 Categorías procesadas: ${categoryMap.size}`);

  // Final verification
  const { count: finalCount } = await currentSupabase
    .from('products')
    .select('*', { count: 'exact', head: true });

  console.log(`\n📊 Total de productos en BD actual: ${finalCount}`);
}

const filename = process.argv[2];

if (!filename) {
  console.error('❌ Por favor proporciona el nombre del archivo JSON');
  console.log('Uso: npx tsx scripts/migrate-lovable-to-current.ts <archivo.json>');
  process.exit(1);
}

migrateProducts(filename);
