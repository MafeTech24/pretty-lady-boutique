// Script to check product relations (variants and images)
import { createClient } from '@supabase/supabase-js';
import { Database } from '../src/integrations/supabase/types';

// Current DB credentials from .env
const CURRENT_URL = 'https://hlqoqlupytunwzewmkik.supabase.co';
const CURRENT_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ';

const currentSupabase = createClient<Database>(CURRENT_URL, CURRENT_KEY);

async function checkProductRelations() {
  console.log('🔍 Verificando relaciones de productos...\n');

  // Get products with variants and images
  const { data: products, error } = await currentSupabase
    .from('products')
    .select(`
      id,
      name,
      slug,
      base_price,
      categories (name),
      product_variants (
        id,
        size,
        color,
        stock,
        price_modifier
      ),
      product_images (
        id,
        image_url,
        sort_order
      )
    `)
    .order('created_at', { ascending: false });

  if (error) {
    console.error('❌ Error:', error);
    return;
  }

  console.log(`📦 Total de productos: ${products?.length || 0}\n`);

  // Statistics
  let productsWithVariants = 0;
  let productsWithImages = 0;
  let totalVariants = 0;
  let totalImages = 0;
  let productsWithoutVariants: string[] = [];
  let productsWithoutImages: string[] = [];

  products?.forEach(p => {
    const variants = (p.product_variants as any[]) || [];
    const images = (p.product_images as any[]) || [];

    if (variants.length > 0) {
      productsWithVariants++;
      totalVariants += variants.length;
    } else {
      productsWithoutVariants.push(p.name);
    }

    if (images.length > 0) {
      productsWithImages++;
      totalImages += images.length;
    } else {
      productsWithoutImages.push(p.name);
    }
  });

  console.log('📊 Estadísticas de relaciones:');
  console.log(`   Productos con variantes: ${productsWithVariants}/${products?.length}`);
  console.log(`   Total de variantes: ${totalVariants}`);
  console.log(`   Promedio de variantes por producto: ${(totalVariants / (products?.length || 1)).toFixed(2)}`);
  console.log(`\n   Productos con imágenes: ${productsWithImages}/${products?.length}`);
  console.log(`   Total de imágenes: ${totalImages}`);
  console.log(`   Promedio de imágenes por producto: ${(totalImages / (products?.length || 1)).toFixed(2)}`);

  if (productsWithoutVariants.length > 0) {
    console.log(`\n⚠️  Productos SIN variantes (${productsWithoutVariants.length}):`);
    productsWithoutVariants.slice(0, 10).forEach(name => {
      console.log(`   - ${name}`);
    });
    if (productsWithoutVariants.length > 10) {
      console.log(`   ... y ${productsWithoutVariants.length - 10} más`);
    }
  }

  if (productsWithoutImages.length > 0) {
    console.log(`\n⚠️  Productos SIN imágenes (${productsWithoutImages.length}):`);
    productsWithoutImages.slice(0, 10).forEach(name => {
      console.log(`   - ${name}`);
    });
    if (productsWithoutImages.length > 10) {
      console.log(`   ... y ${productsWithoutImages.length - 10} más`);
    }
  }

  // Show sample product with full details
  if (products && products.length > 0) {
    const sampleProduct = products[0];
    console.log(`\n📋 Ejemplo de producto completo: "${sampleProduct.name}"`);
    console.log(`   Categoría: ${(sampleProduct.categories as any)?.name || 'N/A'}`);
    console.log(`   Precio base: $${sampleProduct.base_price}`);
    console.log(`   Variantes: ${(sampleProduct.product_variants as any[])?.length || 0}`);
    
    const variants = (sampleProduct.product_variants as any[]) || [];
    if (variants.length > 0) {
      console.log(`   Detalles de variantes:`);
      variants.slice(0, 3).forEach((v, i) => {
        console.log(`     ${i + 1}. Talle ${v.size} - Color ${v.color} - Stock: ${v.stock}`);
      });
    }

    console.log(`   Imágenes: ${(sampleProduct.product_images as any[])?.length || 0}`);
    const images = (sampleProduct.product_images as any[]) || [];
    if (images.length > 0) {
      console.log(`   URLs de imágenes:`);
      images.slice(0, 2).forEach((img, i) => {
        console.log(`     ${i + 1}. ${img.image_url}`);
      });
    }
  }
}

checkProductRelations();
