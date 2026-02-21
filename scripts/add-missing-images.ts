// Script to add image URLs to products without images
import { createClient } from '@supabase/supabase-js';
import { Database } from '../src/integrations/supabase/types';

const CURRENT_URL = 'https://hlqoqlupytunwzewmkik.supabase.co';
const CURRENT_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ';

const supabase = createClient<Database>(CURRENT_URL, CURRENT_KEY);

// Map of product slugs to Unsplash image URLs
const imageUrls: Record<string, string> = {
  'kimono-seda-rose': 'https://images.unsplash.com/photo-1617019114583-affb34d1b3cd?w=400',
  'bralette-encaje-rosa': 'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=400',
  'body-encaje-blanco': 'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=400',
  'conjunto-bordo': 'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=400',
  'slip-saten-negro': 'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=400',
  'camisola-seda-blanca': 'https://images.unsplash.com/photo-1583837860265-1e2e8f7e7a3e?w=400',
  'pantalon-wide-leg-negro': 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=400',
  'falda-lapiz-negra': 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=400',
  'aros-argolla-dorados': 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=400',
  'panuelo-seda-rose': 'https://images.unsplash.com/photo-1601924994987-69e26d50dc26?w=400',
  'falda-linea-a-crema': 'https://images.unsplash.com/photo-1583496661160-fb5886a0aaaa?w=400',
  'collar-perla-dorado': 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=400',
  'vestido-encaje-romantic': 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400',
  'blusa-mangas-globo': 'https://images.unsplash.com/photo-1564257577-a838f9c3c8c5?w=400',
  'pantalon-cigarette-crema': 'https://images.unsplash.com/photo-1594633312681-425c7b97ccd1?w=400',
  'vestido-wrap-rose': 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=400',
};

async function addMissingImages() {
  console.log('🖼️  Agregando imágenes faltantes...\n');

  let updated = 0;
  let skipped = 0;

  for (const [slug, imageUrl] of Object.entries(imageUrls)) {
    // Check if product exists and doesn't have image_url
    const { data: product, error: fetchError } = await supabase
      .from('products')
      .select('id, name, image_url')
      .eq('slug', slug)
      .maybeSingle();

    if (fetchError) {
      console.error(`   ❌ Error al buscar ${slug}:`, fetchError);
      continue;
    }

    if (!product) {
      console.log(`   ⏭️  ${slug}: No encontrado`);
      skipped++;
      continue;
    }

    if (product.image_url) {
      console.log(`   ⏭️  ${product.name}: Ya tiene imagen`);
      skipped++;
      continue;
    }

    // Update product with image URL
    const { error: updateError } = await supabase
      .from('products')
      .update({ image_url: imageUrl })
      .eq('id', product.id);

    if (updateError) {
      console.error(`   ❌ Error al actualizar ${product.name}:`, updateError);
    } else {
      console.log(`   ✅ ${product.name}`);
      updated++;
    }
  }

  console.log(`\n${'='.repeat(60)}`);
  console.log(`✅ Actualizados: ${updated}`);
  console.log(`⏭️  Omitidos: ${skipped}`);
  console.log('='.repeat(60));
}

addMissingImages();
