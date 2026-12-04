# Tienda Online Adan

Repositorio estático para GitHub Pages con Supabase. Actualmente el sitio publicado antes de esta migración es un MVP de publicaciones compartidas, fotos y contacto WhatsApp. La migración `supabase/migrations/202612040001_marketplace_foundation.sql` agrega una base segura para cuentas, productos, fotos, favoritos, conversaciones/mensajes, carrito, pedidos, envíos, notificaciones y reportes.

## Arquitectura actual

- No hay `package.json`, framework frontend ni gestor de paquetes. La página actual es `index.html` con JavaScript de navegador y supabase-js vía CDN.
- GitHub Pages sirve el frontend; Supabase proporciona Auth, Postgres, Storage y Realtime.
- La URL de Supabase y la publishable key pueden estar en el navegador. Nunca agregar `SUPABASE_SECRET_KEY`/`service_role` al HTML, SQL público o historial de Git.
- No se ha configurado una Edge Function ni un backend de pagos. No hay cobro real, confirmación de pagos, tarifas de transporte ni seguimiento externo.

## Aplicar migración de marketplace

1. Revisa y ejecuta `supabase/migrations/202612040001_marketplace_foundation.sql` desde el SQL Editor del proyecto Supabase. Está diseñada para ir después de `supabase-setup.sql`.
2. En Supabase Auth, configura proveedores de email y verifica el sitio/redirect URL de GitHub Pages. Las políticas de usuario autenticado están diseñadas para cuentas normales; el flujo anónimo existente es solo compatibilidad temporal para el MVP antiguo.
3. Asegúrate de que RLS continúe activado. No uses `service_role` en el cliente.
4. Activa GitHub Pages para `main` y prueba el flujo en una copia/ambiente de prueba antes de publicar migraciones en producción.

## Estado y alcance honesto

La migración crea el esquema y políticas RLS; por sí sola **no añade formularios/pantallas** de registro, perfil, favoritos, chat, filtros, checkout, pedidos, mapa ni panel admin al frontend. Esas pantallas requieren integración incremental con la API y pruebas. El endpoint de órdenes solo registra solicitudes pendientes; no procesa dinero. La app actual y el nuevo esquema aún deben integrarse y probarse conjuntamente.

La moderación admin se autoriza exclusivamente con `app_metadata.role = 'admin'` firmado por Supabase; nunca confíes en un rol que el usuario pueda editar en `user_metadata`. No se añade ninguna política que permita al usuario concederse admin.

Ubicación pública: guardar ciudad/provincia y coordenadas aproximadas únicamente con consentimiento. No almacenar direcciones residenciales exactas. Envíos sin una integración oficial muestran precio/seguimiento como no disponible o a consultar.
