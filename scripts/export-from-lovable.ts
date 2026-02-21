// Script to export products from Lovable Supabase DB
import { createClient } from '@supabase/supabase-js';
import { writeFileSync } from 'fs';
import { Database } from '../src/integrations/supabase/types';

// Lovable DB credentials
const LOVABLE_URL = 'https://mrfbtziycnmudjzpcmbh.supabase.co';
const LOVABLE_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1yZmJ0eml5Y25tdWRqenBjbWJoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MjM0NzIsImV4cCI6MjA4NTI5OTQ3Mn0.Yzwln_6x1fm1GZJbsSlBRi-d4_JvZ8wcIB4lo0ozCn8';

const lovableSupabase = createClient<Database>(LOVABLE_URL, LOVABLE_KEY);

async function exportProducts() {
  console.log('🔄 Conectando a la base de datos de Lovable...\n');

  const { data: products, error, count } = await lovableSupabase
    .from('products')
    .select('*', { count: 'exact' })
    .order('created_at', { ascending: false });

  if (error) {
    console.error('❌ Error al exportar productos:', error);
    process.exit(1);
  }

  if (!products || products.length === 0) {
    console.log('⚠️  No se encontraron productos en la BD de Lovable');
    process.exit(0);
  }

  console.log(`✅ Se encontraron ${count} productos en la BD de Lovable\n`);

  // Group by category
  const byCategory = products.reduce((acc: Record<string, number>, p) => {
    acc[p.category] = (acc[p.category] || 0) + 1;
    return acc;
  }, {});

  console.log('📊 Productos por categoría:');
  Object.entries(byCategory).forEach(([cat, count]) => {
    console.log(`  ${cat}: ${count}`);
  });

  // Save to JSON file
  const exportData = {
    exported_at: new Date().toISOString(),
    source_db: LOVABLE_URL,
    total_products: count,
    products: products
  };

  const filename = `lovable-products-export-${Date.now()}.json`;
  writeFileSync(filename, JSON.stringify(exportData, null, 2));

  console.log(`\n💾 Productos exportados exitosamente a: ${filename}`);
  console.log('\n📋 Muestra de productos exportados:');
  products.slice(0, 5).forEach((p, i) => {
    console.log(`${i + 1}. ${p.name} - ${p.category} - $${p.price}`);
  });
}

exportProducts();
