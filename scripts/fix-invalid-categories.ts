// Script to fix invalid category IDs
import { createClient } from '@supabase/supabase-js';
import { Database } from '../src/integrations/supabase/types';

const CURRENT_URL = 'https://hlqoqlupytunwzewmkik.supabase.co';
const CURRENT_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ';

const supabase = createClient<Database>(CURRENT_URL, CURRENT_KEY);

async function fixInvalidCategories() {
  console.log('🔧 Corrigiendo category_id inválidos...\n');

  // Get all categories
  const { data: categories, error: catError } = await supabase
    .from('categories')
    .select('id, name, slug');

  if (catError) {
    console.error('❌ Error al obtener categorías:', catError);
    return;
  }

  console.log('📂 Categorías disponibles:');
  categories.forEach(cat => {
    console.log(`   - ${cat.name} (${cat.slug}) - ID: ${cat.id}`);
  });

  // Find "Vestidos" category
  const vestidosCategory = categories.find(c => c.slug === 'vestidos');
  
  if (!vestidosCategory) {
    console.error('\n❌ No se encontró la categoría "Vestidos"');
    return;
  }

  console.log(`\n✅ Usando categoría "Vestidos" (ID: ${vestidosCategory.id})\n`);

  // Get products with invalid category_id
  const { data: invalidProducts } = await supabase
    .from('products')
    .select('id, name, slug, category_id')
    .eq('category_id', '11111111-1111-1111-1111-111111111111');

  if (!invalidProducts || invalidProducts.length === 0) {
    console.log('✅ No hay productos con category_id inválido');
    return;
  }

  console.log(`🔄 Actualizando ${invalidProducts.length} productos...\n`);

  let updated = 0;
  for (const product of invalidProducts) {
    const { error: updateError } = await supabase
      .from('products')
      .update({ category_id: vestidosCategory.id })
      .eq('id', product.id);

    if (updateError) {
      console.error(`   ❌ Error al actualizar ${product.name}:`, updateError);
    } else {
      console.log(`   ✅ ${product.name}`);
      updated++;
    }
  }

  console.log(`\n${'='.repeat(60)}`);
  console.log(`✅ Actualizados ${updated}/${invalidProducts.length} productos`);
  console.log('='.repeat(60));
}

fixInvalidCategories();
