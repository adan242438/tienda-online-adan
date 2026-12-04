# Tienda Online Adan — marketplace estático

Catálogo comunitario alojado como sitio estático en GitHub Pages, con Supabase como base de datos y almacenamiento de fotos. La clave `publishable` está en el navegador; nunca agregues una `secret`/`service_role` al HTML.

## Activación requerida en Supabase

1. Abre el proyecto `aknojgviwqmesbfegdwo` en Supabase.
2. En **SQL Editor**, crea una consulta, pega el contenido completo de `supabase-setup.sql` y pulsa **Run**. Esto configura las publicaciones, Row Level Security, el bucket público de fotos y sus políticas.
3. En **Authentication → Providers / Sign In**, habilita **Anonymous Sign-Ins**. La aplicación usa una sesión anónima para que cada navegador pueda editar o borrar sus anuncios propios sin pedir contraseña. Si se borran los datos del navegador, se pierde el acceso de edición a esa sesión anónima.
4. Comprueba que Authentication permita usuarios anónimos. No desactives RLS ni hagas públicas las escrituras.
5. En GitHub, habilita Pages en **Settings → Pages** si aún no está activo. El sitio se publica desde `main` / raíz o mediante el workflow de Pages existente.

## Qué hace la web

- Lectura pública de publicaciones activas.
- Crear, modificar y borrar publicaciones de la sesión anónima propietaria.
- Hasta cuatro imágenes JPG, PNG o WebP de máximo 5 MB cada una.
- Categoría, precio en ARS (0 para precio a cotizar), descripción, ciudad/zona, entrega/envío, nombre y WhatsApp del vendedor.
- Consentimiento explícito antes de hacer públicos el nombre, WhatsApp y zona del anunciante.
- Contacto directo por WhatsApp. No procesa pagos ni ofrece pagos protegidos.

## Privacidad y límites

Las publicaciones, fotos, nombre, teléfono y ciudad/zona son públicos. No se debe pedir ni mostrar la dirección particular exacta; acuerden la entrega en un lugar seguro. Cualquier visitante puede leer y copiar la información pública. La autenticación anónima identifica el navegador, no verifica la identidad real del vendedor y no permite recuperar una publicación desde otro dispositivo. Para un marketplace de producción conviene agregar inicio de sesión con correo, moderación/reportes, límites anti-spam y protección de datos.

Las imágenes y los anuncios quedan compartidos en Supabase, no en `localStorage`. Las cuotas, pagos reales, envíos y verificación de vendedores no están implementados.
