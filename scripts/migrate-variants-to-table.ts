// Script to migrate variants from JSONB to product_variants table
import { createClient } from '@supabase/supabase-js';
import { Database } from '../src/integrations/supabase/types';

// Current DB credentials
const CURRENT_URL = 'https://hlqoqlupytunwzewmkik.supabase.co';
const CURRENT_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ';

const supabase = createClient<Database>(CURRENT_URL, CURRENT_KEY);

// Color hex mapping
const colorHexMap: Record<string, string> = {
  'Negro': '#000000',
  'Blanco': '#FFFFFF',
  'Rojo': '#DC143C',
  'Azul': '#4169E1',
  'Rosa': '#FFB6C1',
  'Rosé': '#FFB6C1',
  'Nude': '#E8B89A',
  'Beige': '#F5F5DC',
  'Verde': '#228B22',
  'Morado': '#9370DB',
  'Coral': '#FF7F50',
  'Azul Claro': '#87CEEB',
  'Crema': '#FFFDD0',
  'Bordó': '#800020',
  'Gris': '#808080',
  'Champagne': '#F7E7CE',
};

async function migrateVariants() {
  console.log('🔄 Iniciando migración de variantes...\n');

  // Get all products
  const { data: products, error: productsError } = await supabase
    .from('products')
    .select('id, name, slug');

  if (productsError) {
    console.error('❌ Error al obtener productos:', productsError);
    return;
  }

  console.log(`📦 Encontrados ${products.length} productos\n`);

  let totalVariantsCreated = 0;
  let productsWithVariants = 0;
  let productsSkipped = 0;

  for (const product of products) {
    // Check if product already has variants in product_variants table
    const { data: existingVariants } = await supabase
      .from('product_variants')
      .select('id')
      .eq('product_id', product.id);

    if (existingVariants && existingVariants.length > 0) {
      console.log(`⏭️  ${product.name}: Ya tiene ${existingVariants.length} variantes, omitiendo...`);
      productsSkipped++;
      continue;
    }

    // Get product with JSONB variants field (cast to any to access it)
    const { data: productData, error: productError } = await supabase
      .from('products')
      .select('*')
      .eq('id', product.id)
      .single();

    if (productError) {
      console.error(`❌ Error al obtener ${product.name}:`, productError);
      continue;
    }

    const variants = (productData as any)?.variants;

    if (!variants || !Array.isArray(variants) || variants.length === 0) {
      console.log(`⚠️  ${product.name}: No tiene variantes en JSONB`);
      continue;
    }

    console.log(`\n📝 Procesando ${product.name} (${variants.length} variantes)...`);

    // Create variants in product_variants table
    const variantsToInsert = variants.map((v: any) => ({
      product_id: product.id,
      size: v.talle || v.size,
      color: v.color,
      color_hex: colorHexMap[v.color] || null,
      stock: v.stock || 0,
      price_modifier: 0,
    }));

    const { data: insertedVariants, error: insertError } = await supabase
      .from('product_variants')
      .insert(variantsToInsert)
      .select();

    if (insertError) {
      console.error(`   ❌ Error al insertar variantes:`, insertError);
      continue;
    }

    console.log(`   ✅ Creadas ${insertedVariants.length} variantes`);
    totalVariantsCreated += insertedVariants.length;
    productsWithVariants++;
  }

  console.log('\n' + '='.repeat(60));
  console.log('📊 Resumen de migración:');
  console.log(`   Productos procesados: ${productsWithVariants}`);
  console.log(`   Productos omitidos (ya tenían variantes): ${productsSkipped}`);
  console.log(`   Total de variantes creadas: ${totalVariantsCreated}`);
  console.log('='.repeat(60));
}

migrateVariants();
