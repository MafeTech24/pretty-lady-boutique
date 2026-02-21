// Quick script to check current products in database
import { supabase } from './src/integrations/supabase/client';

async function checkProducts() {
  const { data, error, count } = await supabase
    .from('products')
    .select('id, name, category, price, stock, created_at', { count: 'exact' })
    .order('created_at', { ascending: false });

  if (error) {
    console.error('❌ Error:', error);
    return;
  }

  console.log(`\n📦 Total de productos en la base de datos: ${count}\n`);
  
  if (data && data.length > 0) {
    console.log('Últimos productos creados:');
    data.slice(0, 10).forEach((p, i) => {
      console.log(`${i + 1}. ${p.name} - ${p.category} - $${p.price} (Stock: ${p.stock})`);
    });
    
    // Group by category
    const byCategory = data.reduce((acc: Record<string, number>, p) => {
      acc[p.category] = (acc[p.category] || 0) + 1;
      return acc;
    }, {});
    
    console.log('\n📊 Productos por categoría:');
    Object.entries(byCategory).forEach(([cat, count]) => {
      console.log(`  ${cat}: ${count}`);
    });
  } else {
    console.log('⚠️  No hay productos en la base de datos');
  }
}

checkProducts();
