// Script to check variants of specific products
import { createClient } from '@supabase/supabase-js';
import { Database } from '../src/integrations/supabase/types';

const CURRENT_URL = 'https://hlqoqlupytunwzewmkik.supabase.co';
const CURRENT_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ';

const supabase = createClient<Database>(CURRENT_URL, CURRENT_KEY);

async function checkProductVariants() {
  console.log('🔍 Verificando variantes de productos específicos...\n');

  const productsToCheck = [
    'blusa-mangas-globo',
    'vestido-floral-verano',
    'vestido-cocktail-bordo',
    'body-encaje-blanco',
    'bralette-encaje-rosa'
  ];

  for (const slug of productsToCheck) {
    const { data: product, error } = await supabase
      .from('products')
      .select(`
        id,
        name,
        slug,
        product_variants (
          id,
          size,
          color,
          stock
        )
      `)
      .eq('slug', slug)
      .single();

    if (error) {
      console.log(`❌ ${slug}: No encontrado`);
      continue;
    }

    const variants = (product as any)?.product_variants || [];
    
    console.log(`\n📦 ${product.name} (${slug})`);
    console.log(`   Total variantes: ${variants.length}`);
    
    if (variants.length > 0) {
      const sizes = [...new Set(variants.map((v: any) => v.size))];
      const colors = [...new Set(variants.map((v: any) => v.color))];
      
      console.log(`   Talles únicos: ${sizes.join(', ')}`);
      console.log(`   Colores únicos: ${colors.join(', ')}`);
      
      console.log(`   Variantes:`);
      variants.forEach((v: any) => {
        console.log(`     - Talle ${v.size} | Color ${v.color} | Stock: ${v.stock}`);
      });
    } else {
      console.log(`   ⚠️  SIN VARIANTES`);
    }
  }
}

checkProductVariants();
