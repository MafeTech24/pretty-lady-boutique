# Pretty Lady Boutique - E-commerce Premium

Una maqueta de e-commerce de moda femenina premium diseñada para ofrecer una experiencia de usuario sofisticada y moderna. Este proyecto comenzó como un prototipo en Lovable y ha sido personalizado manualmente para incluir integraciones avanzadas y optimizaciones de diseño.

## ✨ Características Principales

- **Diseño Ultra-Premium**: Interfaz moderna con estética "Glassmorphism", animaciones fluidas con Framer Motion y una paleta de colores curada.
- **Pretty Lady Assistant**: Chatbot inteligente integrado con **Google Gemini 2.5 Flash** que actúa como personal shopper, recomendando productos reales basados en el inventario actual.
- **Carrito de Compras Full**: Gestión de productos, variantes (talla/color) y persistencia de datos.
- **Checkout Simulado**: Proceso de compra completo con formularios de envío y pago (simulado).
- **Dashboard de Productos**: Integración con **Supabase** para la gestión de inventario y categorías en tiempo real.
- **Totalmente Responsive**: Optimizado para una experiencia impecable en móviles, tablets y escritorio.

## 🛠️ Tecnologías Utilizadas

- **Frontend**: React.js con Vite.
- **Estilos**: Tailwind CSS & Shadcn/UI.
- **Backend/Base de Datos**: Supabase (PostgreSQL, Auth).
- **IA**: Google Generative AI (Gemini 2.5 Flash).
- **Animaciones**: Framer Motion & Lucide Icons.
- **Gestión de Estado**: React Query & React Context API.

## 🚀 Configuración Local

Para correr este proyecto en tu entorno local, seguí estos pasos:

1. **Clonar el repositorio**:
   ```bash
   git clone [url-del-repositorio]
   cd pretty-lady-boutique
   ```

2. **Instalar dependencias**:
   ```bash
   npm install
   ```

3. **Configurar el entorno**:
   Copia el archivo `.env.example` a un nuevo archivo llamado `.env` e ingresa tus propias credenciales:
   ```bash
   cp .env.example .env
   ```
   *(Asegúrate de configurar las llaves de Supabase y la API Key de Google AI Studio).*

4. **Iniciar el servidor de desarrollo**:
   ```bash
   npm run dev
   ```

## 🔑 Variables de Entorno

El proyecto requiere las siguientes variables de entorno (ver `.env.example`):

- `VITE_SUPABASE_URL`: URL de tu proyecto en Supabase.
- `VITE_SUPABASE_PUBLISHABLE_KEY`: Tu clave pública (anon) de Supabase.
- `VITE_GOOGLE_AI_API_KEY`: API Key obtenida de [Google AI Studio](https://aistudio.google.com/).

## 🤖 Detalles del Asistente IA

El chatbot "Pretty Lady Assistant" utiliza un modelo de lenguaje avanzado para interactuar con las clientas. Está configurado para:
- Responder en español (Argentina).
- Conocer los productos disponibles en la base de datos de Supabase.
- Mantener un tono servicial y sofisticado de personal shopper.

---

*Este proyecto es una maqueta técnica con fines demostrativos desarrollada originalmente con Lovable y evolucionada mediante desarrollo manual.*
