// Script to check current products in database
import { createClient } from '@supabase/supabase-js';
import { Database } from '../src/integrations/supabase/types';

// Current DB credentials from .env
const CURRENT_URL = 'https://hlqoqlupytunwzewmkik.supabase.co';
const CURRENT_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ';

const currentSupabase = createClient<Database>(CURRENT_URL, CURRENT_KEY);

async function checkCurrentProducts() {
  console.log('🔍 Verificando productos en la BD actual...\n');

  // Get all products with category information
  const { data: products, error } = await currentSupabase
    .from('products')
    .select(`
      *,
      categories (
        id,
        name,
        slug
      )
    `)
    .order('created_at', { ascending: false });

  if (error) {
    console.error('❌ Error:', error);
    return;
  }

  console.log(`📦 Total de productos: ${products?.length || 0}\n`);

  // Group by category
  const byCategory: Record<string, number> = {};
  products?.forEach(p => {
    const cat = (p.categories as any)?.name || 'Sin categoría';
    byCategory[cat] = (byCategory[cat] || 0) + 1;
  });

  console.log('📊 Productos por categoría:');
  Object.entries(byCategory)
    .sort(([a], [b]) => a.localeCompare(b))
    .forEach(([cat, count]) => {
      console.log(`   ${cat}: ${count}`);
    });

  console.log('\n📋 Primeros 10 productos (más recientes):');
  products?.slice(0, 10).forEach((p, i) => {
    const categoryName = (p.categories as any)?.name || 'Sin categoría';
    console.log(`   ${i + 1}. ${p.name} (${p.slug}) - ${categoryName}`);
  });

  console.log('\n📋 Últimos 10 productos (más antiguos):');
  products?.slice(-10).reverse().forEach((p, i) => {
    const categoryName = (p.categories as any)?.name || 'Sin categoría';
    console.log(`   ${i + 1}. ${p.name} (${p.slug}) - ${categoryName}`);
  });
}

checkCurrentProducts();
