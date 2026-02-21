// Clear Cart Script
// Run this in browser console to clear the cart

console.log('🧹 Clearing cart from localStorage...');
localStorage.removeItem('localCart');
localStorage.removeItem('cart_items');
console.log('✅ Cart cleared! Please refresh the page.');
console.log('📝 Then add products again to get fresh data with slug field.');
