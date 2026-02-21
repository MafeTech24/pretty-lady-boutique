// Script to check which products from Lovable are in current DB
import { createClient } from '@supabase/supabase-js';
import lovableExport from '../lovable-products-export-1770181147327.json' assert { type: 'json' };

const CURRENT_URL = 'https://hlqoqlupytunwzewmkik.supabase.co';
const CURRENT_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ';

const supabase = createClient(CURRENT_URL, CURRENT_KEY);

async function checkLovableProducts() {
  console.log('🔍 Verificando productos de Lovable en BD actual...\n');

  const { data: currentProducts, error } = await supabase
    .from('products')
    .select('id, name, slug');

  if (error) {
    console.error('❌ Error:', error);
    return;
  }

  const currentSlugs = new Set(currentProducts.map(p => p.slug));
  const lovableProducts = lovableExport.products;

  console.log(`📦 Productos en BD actual: ${currentProducts.length}`);
  console.log(`📦 Productos en export de Lovable: ${lovableProducts.length}\n`);

  const inBoth: string[] = [];
  const onlyInLovable: string[] = [];
  const onlyInCurrent: string[] = [];

  lovableProducts.forEach((p: any) => {
    if (currentSlugs.has(p.slug)) {
      inBoth.push(p.name);
    } else {
      onlyInLovable.push(p.name);
    }
  });

  currentProducts.forEach(p => {
    const lovableSlug = lovableProducts.find((lp: any) => lp.slug === p.slug);
    if (!lovableSlug) {
      onlyInCurrent.push(p.name);
    }
  });

  console.log(`✅ Productos en AMBAS BDs (${inBoth.length}):`);
  inBoth.forEach(name => console.log(`   - ${name}`));

  console.log(`\n⚠️  Productos SOLO en Lovable (${onlyInLovable.length}):`);
  onlyInLovable.forEach(name => console.log(`   - ${name}`));

  console.log(`\n📝 Productos SOLO en BD actual (${onlyInCurrent.length}):`);
  onlyInCurrent.forEach(name => console.log(`   - ${name}`));
}

checkLovableProducts();
