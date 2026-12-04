# Tienda Online Adán — marketplace comunitario

Sitio estático para GitHub Pages conectado a Supabase. La URL del proyecto y la publishable key están en el frontend y son públicas por diseño; nunca incluyas `SUPABASE_SECRET_KEY` o `service_role` en el repositorio.

## Configuración necesaria

1. Ejecuta `supabase-setup.sql` en Supabase → SQL Editor. Ese esquema crea `public.listings` y el bucket `marketplace-listings`, junto con RLS y políticas de fotos.
2. En Supabase Auth, habilita **Anonymous Sign-Ins**. El sitio crea una sesión anónima para asociar cada publicación y subir imágenes con permisos por propietario.
3. Habilita GitHub Pages desde la rama `main` y raíz del repositorio.

## Funciones conectadas

- Lectura pública de publicaciones activas desde `public.listings`.
- Publicación con título, categoría, precio, descripción, ciudad/zona, condiciones de entrega, nombre y WhatsApp.
- Hasta 4 imágenes JPG/PNG/WebP, 5 MB cada una, en Storage `marketplace-listings`.
- Búsqueda en título, descripción y localidad; filtros por categoría.
- Contacto del vendedor mediante WhatsApp.

Las políticas RLS del esquema existente solo permiten al propietario editar o eliminar sus publicaciones; esta interfaz actual aún no implementa controles para editar/pausar/eliminar. Las sesiones son anónimas y están asociadas al navegador: borrar sus datos puede hacer perder el acceso a la sesión y a la administración de esos anuncios. No hay cuentas con email, pagos, chat, envíos calculados, ni panel administrativo en esta versión. Los anuncios y teléfonos son visibles públicamente; no publiques direcciones exactas.

Si Supabase devuelve `Invalid API key`, verifica que la publishable key corresponde a este proyecto y esté activa. No reemplaces la clave con una `secret`.
