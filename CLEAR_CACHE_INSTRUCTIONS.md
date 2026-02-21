# Instrucciones para Limpiar el Caché

El problema es que la aplicación está mostrando datos cacheados viejos, aunque Supabase tiene los productos correctos.

## Pasos para solucionar:

### Opción 1: Limpiar caché desde la consola del navegador

1. Abre tu navegador en `http://localhost:5173`
2. Presiona **F12** para abrir Developer Tools
3. Ve a la pestaña **Console**
4. Pega este código y presiona Enter:

```javascript
localStorage.clear();
sessionStorage.clear();
location.reload();
```

### Opción 2: Verificar qué datos devuelve Supabase

En la misma consola, ejecuta:

```javascript
fetch('https://hlqoqlupytunwzewmkik.supabase.co/rest/v1/products?select=id,name,slug,base_price&is_active=eq.true&order=created_at.desc', {
  headers: {
    'apikey': 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhscW9xbHVweXR1bnd6ZXdta2lrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk3MzQwODQsImV4cCI6MjA4NTMxMDA4NH0.eSdfbA8jNwy-F8RYJgVHHIiNs2B5EaY-AgR3d81WJQQ'
  }
})
.then(r => r.json())
.then(data => console.log('Productos desde Supabase:', data));
```

### Opción 3: Hard Reload del navegador

1. Presiona **Ctrl + Shift + R** (Windows) o **Cmd + Shift + R** (Mac)
2. Esto fuerza una recarga completa sin caché

## Qué esperar:

Después de limpiar el caché, deberías ver:
- 8 productos nuevos (Conjunto Encaje Romántico, Conjunto Satén Elegante, etc.)
- Al abrir un producto, deberías ver talles (85, 90, 95, 100) y colores
- El botón "Agregar al carrito" debería funcionar

Avísame qué pasa después de probar estas opciones.
