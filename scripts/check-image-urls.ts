// Script to check image URLs in products table
import { createClient } from '@supabase/supabase-js';
import { Database } from '../src/integrations/supabase/types';

// Current DB credentials from .env
const CURRENT_URL = 'https://hlqoqlupytunwzewmkik.supabase.co';
const CURRENT_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ';

const currentSupabase = createClient<Database>(CURRENT_URL, CURRENT_KEY);

async function checkImageUrls() {
  console.log('🔍 Verificando URLs de imágenes en la tabla products...\n');

  const { data: products, error } = await currentSupabase
    .from('products')
    .select('id, name, image_url')
    .order('created_at', { ascending: false });

  if (error) {
    console.error('❌ Error:', error);
    return;
  }

  const productsWithImageUrl = products?.filter(p => p.image_url) || [];
  const productsWithoutImageUrl = products?.filter(p => !p.image_url) || [];

  console.log(`📦 Total de productos: ${products?.length || 0}`);
  console.log(`✅ Productos con image_url: ${productsWithImageUrl.length}`);
  console.log(`❌ Productos sin image_url: ${productsWithoutImageUrl.length}\n`);

  if (productsWithImageUrl.length > 0) {
    console.log('📋 Primeros 5 productos con image_url:');
    productsWithImageUrl.slice(0, 5).forEach((p, i) => {
      console.log(`   ${i + 1}. ${p.name}`);
      console.log(`      URL: ${p.image_url}\n`);
    });
  }

  if (productsWithoutImageUrl.length > 0) {
    console.log('⚠️  Productos sin image_url:');
    productsWithoutImageUrl.forEach((p, i) => {
      console.log(`   ${i + 1}. ${p.name}`);
    });
  }
}

checkImageUrls();
