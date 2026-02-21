// Script to check for data integrity issues
import { createClient } from '@supabase/supabase-js';
import { Database } from '../src/integrations/supabase/types';

const CURRENT_URL = 'https://hlqoqlupytunwzewmkik.supabase.co';
const CURRENT_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ';

const supabase = createClient<Database>(CURRENT_URL, CURRENT_KEY);

async function checkDataIntegrity() {
  console.log('🔍 Verificando integridad de datos...\n');

  // Check for products with invalid category_id
  const { data: products, error } = await supabase
    .from('products')
    .select('id, name, slug, category_id');

  if (error) {
    console.error('❌ Error:', error);
    return;
  }

  console.log(`📦 Total productos: ${products.length}\n`);

  // Check for invalid category IDs
  const invalidCategoryIds = products.filter(p => {
    const catId = p.category_id;
    return !catId || catId.includes('1111') || catId.length > 40;
  });

  if (invalidCategoryIds.length > 0) {
    console.log(`⚠️  Productos con category_id inválido (${invalidCategoryIds.length}):`);
    invalidCategoryIds.forEach(p => {
      console.log(`   - ${p.name} (${p.slug})`);
      console.log(`     category_id: ${p.category_id}`);
    });
  } else {
    console.log('✅ Todos los productos tienen category_id válido');
  }

  // Check for duplicate slugs
  const slugCounts = new Map<string, number>();
  products.forEach(p => {
    slugCounts.set(p.slug, (slugCounts.get(p.slug) || 0) + 1);
  });

  const duplicates = Array.from(slugCounts.entries()).filter(([_, count]) => count > 1);
  
  if (duplicates.length > 0) {
    console.log(`\n⚠️  Slugs duplicados (${duplicates.length}):`);
    duplicates.forEach(([slug, count]) => {
      console.log(`   - ${slug}: ${count} veces`);
    });
  } else {
    console.log('\n✅ No hay slugs duplicados');
  }

  // Check products without variants
  const { data: productsWithVariants } = await supabase
    .from('products')
    .select(`
      id,
      name,
      slug,
      product_variants(id)
    `);

  const withoutVariants = productsWithVariants?.filter(p => {
    const variants = (p as any).product_variants;
    return !variants || variants.length === 0;
  }) || [];

  if (withoutVariants.length > 0) {
    console.log(`\n⚠️  Productos sin variantes (${withoutVariants.length}):`);
    withoutVariants.forEach(p => {
      console.log(`   - ${p.name} (${p.slug})`);
    });
  } else {
    console.log('\n✅ Todos los productos tienen variantes');
  }
}

checkDataIntegrity();
